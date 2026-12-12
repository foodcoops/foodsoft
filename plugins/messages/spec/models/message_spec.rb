# frozen_string_literal: true

require 'spec_helper'

describe Message do
  let(:sender) { create(:user) }
  let(:recipient) { create(:user) }
  let(:other_user) { create(:user) }

  def create_message(subject:, body:, private: false, reply_to: nil, recipients: [recipient])
    message = described_class.new(sender: sender, subject: subject, body: body, private: private, reply_to: reply_to)
    message.add_recipients(recipients.map(&:id))
    message.save!
    message
  end

  describe '.search' do
    let!(:subject_match) { create_message(subject: 'Pickup on Friday', body: 'See you') }
    let!(:body_match) { create_message(subject: 'Hello', body: 'The pickup moves to Friday') }

    before { create_message(subject: 'Hello', body: 'Nothing here') }

    it 'finds messages by subject and body, ignoring case' do
      expect(described_class.search('PICKUP')).to contain_exactly(subject_match, body_match)
    end

    it 'finds nothing when nothing matches' do
      expect(described_class.search('cheese')).to be_empty
    end

    it 'treats LIKE wildcards as normal characters' do
      expect(described_class.search('%')).to be_empty
      expect(described_class.search('_')).to be_empty
    end

    it 'can be combined with readable_for without showing private messages of others' do
      private_message = create_message(subject: 'Pickup secret', body: 'x', private: true)
      expect(described_class.readable_for(recipient).search('pickup')).to include(private_message)
      expect(described_class.readable_for(other_user).search('pickup')).not_to include(private_message)
    end
  end

  describe '.thread_ids_matching' do
    let!(:thread) { create_message(subject: 'Vegetables', body: 'Who brings the box?') }

    before do
      create_message(subject: 'Re: Vegetables', body: 'I bring the potatoes', reply_to: thread.id)
      create_message(subject: 'Cheese', body: 'Nothing')
    end

    def matching_threads(query, user)
      described_class.threads.where(id: described_class.thread_ids_matching(query, user))
    end

    it 'finds a thread by its first message' do
      expect(matching_threads('box', recipient)).to contain_exactly(thread)
    end

    it 'finds a thread by a reply' do
      expect(matching_threads('potatoes', recipient)).to contain_exactly(thread)
    end

    it 'ignores replies the user cannot read' do
      create_message(subject: 'Re: Vegetables', body: 'secret carrots', reply_to: thread.id, private: true)
      expect(matching_threads('carrots', recipient)).to contain_exactly(thread)
      expect(matching_threads('carrots', other_user)).to be_empty
    end
  end
end
