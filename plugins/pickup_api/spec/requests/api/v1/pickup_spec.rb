require 'spec_helper'

# Run from the foodsoft root: bundle exec rspec plugins/pickup_api/spec
describe Api::V1::PickupController, type: :request do
  let(:user) { create(:user, :ordergroup) }
  let(:token) { create(:oauth2_access_token, resource_owner_id: user.id, scopes: 'none').token }
  let(:headers) { { 'Authorization' => "Bearer #{token}", 'Accept' => 'application/json' } }
  let(:base) { "/#{FoodsoftConfig[:default_scope]}/api/v1/pickup" }
  let(:json) { JSON.parse(response.body) }

  let(:order) { create(:order, article_count: 2) }
  let(:order_article) { order.order_articles.first }
  let(:group_order) { create(:group_order, ordergroup: user.ordergroup, order_id: order.id) }
  let!(:goa) { create(:group_order_article, group_order: group_order, order_article: order_article, quantity: 3) }

  before { order.update_columns(state: 'finished', pickup: Date.current) }

  it 'requires a valid token' do
    get base, headers: headers.merge('Authorization' => 'Bearer invalid')
    expect(response).to have_http_status(:unauthorized)
  end

  describe 'GET /pickup' do
    it "returns the current user's group orders with articles" do
      get base, headers: headers
      expect(response).to have_http_status(:ok)
      go = json['group_orders'].sole
      expect(go.keys).to eq %w[id ends pickup state order_id name supplier_note articles comments]
      expect(go).to include('id' => group_order.id, 'order_id' => order.id, 'state' => 'finished')
      expect(go['articles'].sole)
        .to include('id' => goa.id, 'ordered' => 3, 'name' => order_article.article_version.name)
    end

    it 'returns group orders of another ordergroup when ordergroup_id is given' do
      get base, params: { ordergroup_id: create(:ordergroup).id }, headers: headers
      expect(json['group_orders']).to be_empty
    end

    it 'leaves out orders picked up before the requested number of weeks' do
      order.update_columns(pickup: 3.weeks.ago.to_date)
      get base, params: { weeks: 2 }, headers: headers
      expect(json['group_orders']).to be_empty
      get base, params: { weeks: 4 }, headers: headers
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
      o = json['orders'].sole
      expect(o.keys).to eq %w[id name state ends pickup supplier_note articles comments]
      grouporder = o['articles'].sole['grouporders'].sole
      expect(grouporder.keys).to eq %w[id ordergroup_name ordered tolerance received]
      expect(grouporder).to include('id' => goa.id, 'ordergroup_name' => user.ordergroup.name, 'ordered' => 3)
    end
  end

  it 'answers unknown resources with 204' do
    get "#{base}/whatever", headers: headers
    expect(response).to have_http_status(:no_content)
  end

  describe 'PATCH /pickup/:order_id' do
    def patch_order(params, id: order.id)
      patch "#{base}/#{id}", params: params, headers: headers, as: :json
    end

    it 'creates a comment and updates results including units_received' do
      patch_order(comment: 'two missing', updates: { goa.id => { result: 1 } })
      expect(response).to have_http_status(:no_content)
      expect(order.comments.last).to have_attributes(text: 'two missing', user_id: user.id)
      expect(goa.reload.result).to eq 1
      expect(order_article.reload.units_received).to eq 1
    end

    it 'ignores blank comments' do
      expect { patch_order(comment: '') }.not_to change(OrderComment, :count)
    end

    it 'does not touch units_received when update_result_sum is false' do
      expect { patch_order(updates: { goa.id => { result: 1 } }, update_result_sum: false) }
        .not_to(change { order_article.reload.units_received })
      expect(goa.reload.result).to eq 1
    end

    it 'returns 404 for an unknown order' do
      patch_order({ comment: 'hello' }, id: 0)
      expect(response).to have_http_status(:not_found)
    end

    it 'rolls back everything when one group order article is unknown' do
      expect { patch_order(comment: 'hello', updates: { goa.id => { result: 1 }, 0 => { result: 1 } }) }
        .not_to change(OrderComment, :count)
      expect(response).to have_http_status(:not_found)
      expect(goa.reload[:result]).to be_nil
    end
  end
end
