require 'factory_bot'

FactoryBot.define do
  factory :bank_gateway_callback do
    association :bank_gateway
    token { SecureRandom.urlsafe_base64(BankGatewayCallback::TOKEN_BYTES) }
    expires_at { Time.now.utc + BankGatewayCallback::VALID_FOR }
  end
end
