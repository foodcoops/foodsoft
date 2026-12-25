# frozen_string_literal: true

require 'spec_helper'

describe MessagesController do
  render_views

  let(:user) { create(:user) }

  before do
    %w[Pickup Cheese].each do |subject|
      message = Message.new(sender: user, subject: subject, body: "About #{subject.downcase}")
      message.add_recipients([user.id])
      message.save!
    end
    login user
  end

  describe 'GET index with query' do
    it 'shows only matching messages' do
      get_with_defaults :index, params: { query: 'pickup' }
      expect(response).to have_http_status(:success)
      expect(response.body).to include('Pickup')
      expect(response.body).not_to include('Cheese')
    end

    it 'shows a hint when nothing matches' do
      get_with_defaults :index, params: { query: 'nothing' }, xhr: true, format: :js
      expect(response).to have_http_status(:success)
      expect(response.body).to include(I18n.t('messages.messages.no_results'))
    end
  end

  describe 'items per page buttons' do
    before do
      21.times do |i|
        message = Message.new(sender: user, subject: "Pickup #{i}", body: 'About pickup')
        message.add_recipients([user.id])
        message.save!
      end
    end

    it 'keep the search query' do
      get_with_defaults :index, params: { query: 'pickup' }
      links = Nokogiri::HTML(response.body).css('a.btn').map { |a| a['href'] }
      expect(links).to include(a_string_including('per_page=50').and(a_string_including('query=pickup')))
    end
  end

  describe 'address bar' do
    it 'is updated with search and page after a javascript update' do
      get_with_defaults :index, params: { query: 'pickup', page: 1 }, xhr: true, format: :js
      expect(response.body).to include('history.replaceState')
      expect(response.body).to include('/messages?page=1&query=pickup')
    end
  end
end
