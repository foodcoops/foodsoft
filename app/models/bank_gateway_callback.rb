# One-time callback for a bank gateway.
#
# A gateway redirects to our callback url after an import or a payment. The
# `result` reference that comes back with it tells us where to fetch the
# transactions from, so without further checks anyone who knows such a url
# could make us fetch arbitrary data with the gateway credentials, and the
# data itself would not be tied to anything we asked for.
#
# A record is created when we hand a callback url to the gateway and is valid
# for a single use. It also keeps track of which invoices a payment was made
# out for, so the same invoices are not paid out twice.
class BankGatewayCallback < ApplicationRecord
  # How long a callback may be used after it was created. The user is redirected
  # to their bank and has to log in there, so this needs to cover a slow login.
  VALID_FOR = 15.minutes

  # Length of the token in bytes, rendered as base64url (~3 bits per byte).
  TOKEN_BYTES = 24

  belongs_to :bank_gateway
  belongs_to :bank_account, optional: true
  belongs_to :user, optional: true

  # Codec for the invoice id list. Input is user supplied, so anything that is
  # not a whole id is dropped here rather than coerced: Integer('2.5') would
  # otherwise quietly turn into invoice 2.
  module IdList
    def self.load(value)
      return nil if value.blank?

      value.to_s.split(',').filter_map { |v| v.match?(/\A\d+\z/) ? v.to_i : nil }
    end

    def self.dump(value)
      ids = Array(value).filter_map { |v| v.to_s.match?(/\A\d+\z/) ? v.to_i : nil }
      ids.empty? ? nil : ids.join(',')
    end
  end

  # Invoices a payment was started for. Stored as a comma separated list of ids
  # rather than serialized objects: the column is only ours, and a list of ids
  # cannot grow into an arbitrary structure.
  serialize :invoice_ids, type: Array, coder: IdList

  scope :live, -> { where(consumed_at: nil).where(expires_at: Time.now.utc..) }
  scope :expired, -> { where(consumed_at: nil, expires_at: ...Time.now.utc) }

  # Issues a single-use callback for a gateway.
  #
  # @param bank_gateway [BankGateway] gateway the callback belongs to
  # @param bank_account [BankAccount, nil] restricts the import to this account
  # @param bank_account_id [Integer, nil] same restriction, by id; for callers
  #   that only have an id, since assigning an id to `bank_account` raises
  # @param user [User, nil] user who started it, for notifications
  # @param invoice_ids [Array<Integer>, nil] invoices a payment was started for
  # @param payments_digest [String, nil] fingerprint of the payment payload
  # @return [BankGatewayCallback] persisted record with a token
  def self.issue!(bank_gateway:, bank_account: nil, bank_account_id: nil, user: nil,
                  invoice_ids: nil, payments_digest: nil)
    raise ArgumentError, 'give bank_account or bank_account_id, not both' if bank_account && bank_account_id

    # Only ever one of the two writers. Handing both to `create!` looks harmless
    # when the id is nil, but it is not: the id assignment resets the association
    # target that belongs_to cached from the object, which leaves the callback
    # pointing at no account at all -- a row with a null bank_account_id and an
    # empty in-memory association, i.e. an import that silently covers every
    # account instead of the one that was asked for.
    attributes = if bank_account
                   { bank_account: bank_account }
                 else
                   { bank_account_id: bank_account_id }
                 end

    create!(
      attributes.merge(
        bank_gateway: bank_gateway,
        user: user,
        invoice_ids: invoice_ids,
        payments_digest: payments_digest,
        token: generate_token,
        expires_at: Time.now.utc + VALID_FOR
      )
    )
  end

  # Finds the record a token belongs to and marks it used.
  #
  # Consumption is a single atomic update, so two concurrent requests carrying
  # the same token cannot both get through: whichever one does not change a row
  # loses and is told the callback was already used. Raises when the token is
  # unknown, expired or already used.
  def self.consume!(token)
    token = token.to_s
    return raise(InvalidCallback, :invalid) unless token.match?(TOKEN_FORMAT)

    # Looked up by the unique index, then compared with compare_digest so a
    # token that is wrong from the first character does not fail faster than one
    # that is nearly right.
    record = live.find_by(token: token)
    if record.nil?
      raise InvalidCallback, :expired if expired.where(token: token).exists?

      raise InvalidCallback, :unknown
    end
    raise InvalidCallback, :invalid unless ActiveSupport::SecurityUtils.secure_compare(record.token, token)

    # Atomic: only the request that flips consumed_at may use this callback.
    claimed = BankGatewayCallback.where(id: record.id).where(consumed_at: nil)
                                 .update_all(consumed_at: Time.now.utc)
    raise InvalidCallback, :used if claimed.zero?

    record
  end

  # Fingerprint of a payment payload, used to notice a repeated transfer.
  def self.digest(payments)
    Digest::SHA256.hexdigest(canonize(payments))
  end

  # Removes callbacks that can no longer be used, so the table does not fill up
  # with tokens that will never be redeemed.
  #
  # Only rows past their expiry may be deleted, so a callback cannot vanish while
  # it is still redeemable. Expiry is what makes a callback dead; `created_at` is
  # deliberately not used.
  def self.prune!(retain_after_expiry: 7.days)
    cutoff = Time.now.utc - retain_after_expiry
    dead = where(expires_at: ...cutoff)
    n = dead.count
    dead.delete_all
    n
  end

  def live?
    consumed_at.nil? && expires_at > Time.now.utc
  end

  # Normalises user supplied ids before they reach IdList. Anything that is not
  # a whole positive id is dropped, never coerced: Integer(2.5) is 2, which would
  # silently aim a payment confirmation at an unrelated invoice.
  def invoice_ids=(value)
    super Array(value).filter_map { |v| v.to_s.match?(/\A\d+\z/) ? v.to_i : nil }
  end

  # The invoices this callback was issued for, when it was a payment.
  def invoice_id_list
    Array(invoice_ids)
  end

  class InvalidCallback < StandardError
    REASONS = %i[unknown used expired invalid].freeze

    def initialize(reason = :invalid)
      reason = :invalid unless REASONS.include?(reason)
      @reason = reason
      super I18n.t("finance.bank_gateways.callback.error.#{reason}")
    end

    attr_reader :reason
  end

  TOKEN_FORMAT = /\A[0-9a-zA-Z_-]{#{TOKEN_BYTES * 4 / 3}}\z/.freeze

  # The token is the only thing that authenticates the callback, so it has to be
  # unguessable: 24 random bytes are ~144 bits.
  def self.generate_token
    SecureRandom.urlsafe_base64(TOKEN_BYTES)
  end

  # Deterministic representation of a payload, so equal payments give equal
  # digests regardless of key order.
  #
  # Two subtle traps this avoids:
  #
  # * Sorting must not throw away the original key. `keys.map(&:to_s).sort` and
  #   then looking the value up by that string silently returns nil for every
  #   symbol-keyed hash, which made every payload digest identically. The sort
  #   key is a string, the lookup key is the original.
  # * The key/value pair must be built outside string interpolation. Inside
  #   "#{...}" the name `object` refers to the enclosing block local, not the
  #   method parameter, so it interpolates as empty and every value again
  #   digests as 'null'. The explicit block argument is what makes it a value.
  #
  # Every value keeps its type and every branch recurses. Hash/Array must be
  # matched in their own clauses: anything looser would render them via inspect,
  # which is wrong twice over -- Hash#inspect writes symbol keys as `key:`, the
  # exact collision this method exists to avoid, and it never comes back through
  # canonize, so nested payloads contribute nothing to the digest.
  #
  # The fallback keeps the class name alongside the inspect output, since a bare
  # inspect of a value containing ':' would re-introduce that collision. Dates
  # are rendered explicitly because +to_json+ on a Date would reach for an
  # application that is not loaded here.
  def self.canonize(object)
    case object
    when Hash
      parts = object.keys.sort_by(&:to_s).map do |key|
        [canonize(key), canonize(object[key])]
      end
      '{' + parts.map { |k, v| "#{k}=#{v}" }.join(',') + '}'
    when Array
      items = object.map { |v| canonize(v) }
      '[' + items.join(',') + ']'
    when Symbol
      out = "symbol:"
      out + object.to_s
    when String
      out = "string:"
      out + object
    when Integer
      out = "integer:"
      out + object.to_s
    when Float
      # Equal values must digest equal, and float formatting is platform
      # dependent, so a payment amount that arrives as 10.0 versus '10.0' stays
      # distinguishable but 10.0 versus 10.0 does not flicker between runs.
      out = "float:"
      out + object.to_s
    when BigDecimal
      out = "bigdecimal:"
      out + object.to_s('F')
    when true
      'bool:true'
    when false
      'bool:false'
    when Date
      out = "date:"
      out + object.iso8601
    when Time
      out = "time:"
      out + object.utc.iso8601(6)
    when nil
      'null'
    else
      out = "#{object.class.name}:"
      out + object.inspect
    end
  end
end
