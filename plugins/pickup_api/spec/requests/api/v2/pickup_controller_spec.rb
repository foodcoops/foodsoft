# frozen_string_literal: true

require 'spec_helper'

# Specs for the pickup API of the pickup and distribute apps.
#
# These expectations describe the behaviour of Api::V2::PickupController as it
# exists today, which is not the same as Api::V1::PickupController (see the
# notes below where the two differ).
#
# Run from the foodsoft root with the plugin enabled in the Gemfile:
#   bundle exec rspec plugins/pickup_api/spec
describe Api::V2::PickupController do
  # Decimal quantities are serialised as strings by the json encoder in this
  # environment, so compare numeric fields after converting them.
  def num(value)
    Float(value)
  rescue TypeError, ArgumentError
    nil
  end

  # response.body is read lazily on purpose: a `let` would be memoized against
  # the first request and silently return stale data in examples that issue
  # more than one request.
  def json
    JSON.parse(response.body)
  end

  let(:user) { create(:user, :ordergroup) }
  let(:token) { create(:oauth2_access_token, resource_owner_id: user.id, scopes: 'none').token }
  let(:headers) { { 'Authorization' => "Bearer #{token}", 'Accept' => 'application/json' } }
  let(:base) { "/#{FoodsoftConfig[:default_scope]}/api/v2/pickup" }
  let(:order) { create(:order, article_count: 2) }
  let(:order_article) { order.order_articles.first }
  let(:group_order) { create(:group_order, ordergroup: user.ordergroup, order_id: order.id) }
  let!(:goa) { create(:group_order_article, group_order: group_order, order_article: order_article, quantity: 3) }

  # `params` has to be forwarded as keywords: ActionDispatch defines
  # `patch(path, **args)`, so a positional hash raises ArgumentError.
  def patch_pickup(params, id = order.id)
    patch "#{base}/#{id}", params: params, headers: headers, as: :json
  end

  before { order.update_columns(state: 'finished', pickup: Date.current) }

  it 'requires a valid token' do
    get base, headers: headers.merge('Authorization' => 'Bearer invalid')
    expect(response).to have_http_status(:unauthorized)
  end

  describe 'GET /pickup' do
    it 'returns the current user group orders with articles' do
      get base, headers: headers
      expect(response).to have_http_status(:ok)
      group = json['group_orders'].sole
      expect(group).to include(
        'id' => group_order.id,
        'order_id' => order.id,
        'name' => order.name,
        'state' => 'finished'
      )
    end

    it 'returns group orders of another ordergroup when ordergroup_id is given' do
      get base, params: { ordergroup_id: create(:ordergroup).id }, headers: headers
      expect(json['group_orders']).to be_empty
    end

    it 'includes the article fields the pickup app needs' do
      get base, headers: headers
      article = json['group_orders'].sole['articles'].sole
      expect(article['id']).to eq goa.id
      expect(article['grouporder_article_id']).to eq order_article.id
      expect(article['name']).to eq order_article.article_version.name
      expect(article['unit_group_order']).to eq order_article.article_version.group_order_unit
      expect(num(article['ordered'])).to eq 3.0
    end

    it 'leaves out orders picked up before the pickup window' do
      # last_weeks runs from weeks_ago(params[:weeks]) to weeks_since(1) and
      # defaults to 5 weeks, so a pickup date older than that is excluded.
      order.update_columns(pickup: 9.weeks.ago.to_date)
      get base, headers: headers
      expect(json['group_orders']).to be_empty
    end

    it 'includes orders picked up inside the default pickup window' do
      order.update_columns(pickup: 3.weeks.ago.to_date)
      get base, headers: headers
      expect(json['group_orders'].size).to eq 1
    end

    it 'accepts a weeks parameter from the query string' do
      # Query params always arrive as strings; the value has to be coerced
      # before Time#weeks_ago, which raises NoMethodError on a String.
      order.update_columns(pickup: 10.days.ago.to_date)
      get base, params: { weeks: 1 }, headers: headers
      expect(json['group_orders']).to be_empty
      get base, params: { weeks: 3 }, headers: headers
      expect(json['group_orders'].size).to eq 1
    end
  end

  describe 'GET /pickup/users' do
    it 'lists users with and without ordergroup' do
      other = create(:user)
      get "#{base}/users", headers: headers
      users = json['users'].index_by { |u| u['id'] }
      expect(users[user.id])
        .to include('ordergroup_id' => user.ordergroup.id, 'ordergroup_name' => user.ordergroup.name)
      expect(users[other.id]).to include('ordergroup_id' => nil, 'ordergroup_name' => nil)
    end
  end

  describe 'GET /pickup/orders' do
    it 'returns an overview without articles' do
      get "#{base}/orders", headers: headers
      expect(json['orders'].sole.keys).to eq %w[id name state ends pickup supplier_note]
    end

    it 'returns the requested orders with group order articles only' do
      get "#{base}/orders", params: { ids: order.id.to_s }, headers: headers
      order_json = json['orders'].sole
      expect(order_json.keys).to eq %w[id name state ends pickup supplier_note articles comments]
      grouporder = order_json['articles'].sole['grouporders'].sole
      expect(grouporder.keys).to eq %w[id ordergroup_name ordered tolerance received]
      expect(grouporder['id']).to eq goa.id
      expect(grouporder['ordergroup_name']).to eq user.ordergroup.name
      expect(num(grouporder['ordered'])).to eq 3.0
    end

    it 'names the ordergroup "none" for group orders without one' do
      group_order.update_column(:ordergroup_id, nil)
      get "#{base}/orders", params: { ids: order.id.to_s }, headers: headers
      grouporder = json['orders'].sole['articles'].sole['grouporders'].sole
      expect(grouporder['ordergroup_name']).to eq 'none'
    end
  end

  it 'answers unknown resources with 204' do
    get "#{base}/whatever", headers: headers
    expect(response).to have_http_status(:no_content)
  end

  describe 'PATCH /pickup/:id' do
    it 'creates a comment and updates results including units_received' do
      patch_pickup({ 'comment' => 'two missing', 'updates' => { goa.id.to_s => { 'result' => 1 } } })
      expect(response).to have_http_status(:no_content)
      expect(order.comments.last).to have_attributes(text: 'two missing', user_id: user.id)
      expect(num(goa.reload.result)).to eq 1.0
      expect(num(order_article.reload.units_received)).to eq 1.0
    end

    it 'does not touch units_received when update_result_sum is false' do
      expect { patch_pickup({ 'updates' => { goa.id.to_s => { 'result' => 1 } }, 'update_result_sum' => false }) }
        .not_to(change { order_article.reload.units_received })
      expect(num(goa.reload.result)).to eq 1.0
    end

    it 'returns 404 for an unknown order' do
      patch_pickup({ 'comment' => 'hello' }, 0)
      expect(response).to have_http_status(:not_found)
    end

    it 'leaves blank comments alone' do
      expect { patch_pickup({ 'comment' => '' }) }.not_to change(OrderComment, :count)
    end

    it 'still stores the comment when a group order article is unknown' do
      # v2 wraps only the GroupOrderArticle updates in a transaction and
      # writes the comment outside of it, so a failed article lookup rolls
      # back the article changes but keeps the comment. v1 did all of this in
      # a single transaction.
      expect do
        patch_pickup({ 'comment' => 'hello', 'updates' => { goa.id.to_s => { 'result' => 1 }, '0' => { 'result' => 1 } } })
      end.to change(OrderComment, :count).by(1)
      expect(response).to have_http_status(:not_found)
      expect(goa.reload[:result]).to be_nil
    end
  end
end
