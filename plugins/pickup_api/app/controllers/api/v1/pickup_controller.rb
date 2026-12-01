# API for the pickup and distribute apps.
#
#   GET   /api/v1/pickup                  group orders of one ordergroup (+ordergroup_id+, default: own)
#   GET   /api/v1/pickup/users            all active users with their ordergroup
#   GET   /api/v1/pickup/orders           recent finished orders (overview)
#   GET   /api/v1/pickup/orders?ids=1,2   those orders including all group order articles
#   PATCH /api/v1/pickup/:order_id        add an order comment and/or update group order articles
#
# Recent means a pickup date within the last +weeks+ (default 5) weeks or the next week.
#
# @note Only a valid token is required (no scope or role check), as before the extraction.
class Api::V1::PickupController < Api::BaseController
  DEFAULT_WEEKS = 5
  FINISHED_STATES = %w[finished received closed].freeze

  def index
    ordergroup_id = params.fetch(:ordergroup_id, nil) || current_ordergroup&.id
    render json: { group_orders: pickup_group_orders(ordergroup_id).map { |group_order| group_order_json(group_order) } }
  end

  def show
    case params.require(:id)
    when 'users'
      render json: { users: users_with_ordergroup.map { |user| user_json(user) } }
    when 'orders'
      order_ids = params.fetch(:ids, '').split(',').map(&:to_i)
      if order_ids.any?
        render json: { orders: orders_with_group_order_articles(order_ids).map { |order| order_json(order) } }
      else
        render json: { orders: recent_orders.map { |order| order_summary_json(order) } }
      end
    else
      head :no_content
    end
  end

  # Params:
  #   comment             - text of a new order comment (ignored if blank or invalid)
  #   updates             - { group_order_article_id => { attribute => value } }, saved without validation
  #   update_result_sum   - recalculate +units_received+ of the order article when +result+ changed (default true)
  def update
    order = Order.find(params.require(:id))
    comment = params[:comment]
    recalculate = ActiveModel::Type::Boolean.new.cast(params.fetch(:update_result_sum, true)) != false

    Order.transaction do
      order.comments.create(user: current_user, text: comment) if comment.present?

      order_article_ids = []
      params.fetch(:updates, {}).each do |goa_id, attributes|
        goa = GroupOrderArticle.find(goa_id)
        attributes.each do |attribute, value|
          goa.update_attribute(attribute, value) # allows updates for closed orders, skips validation
          order_article_ids << goa.order_article_id if attribute == 'result'
        end
      end

      update_units_received(order_article_ids) if recalculate
    end

    head :no_content
  end

  private

  def pickup_group_orders(ordergroup_id)
    scope = GroupOrder
            .includes(group_order_articles: { order_article: :article_version }, order: %i[supplier comments])
            .references(:orders)
            .where(ordergroup_id: ordergroup_id)
            .limit(200)

    scope.where(orders: { state: 'open', pickup: nil, ends: open_orders_range }) # e.g. returning empties
         .or(scope.where(orders: { state: 'open', supplier_id: nil, ends: open_orders_range })) # stock
         .or(scope.where(orders: { state: FINISHED_STATES, pickup: pickup_range }))
  end

  def users_with_ordergroup
    ordergroups = Membership.joins(:group)
                            .where(groups: { type: 'Ordergroup' })
                            .select('memberships.user_id, groups.*')
    User.undeleted
        .joins("LEFT JOIN (#{ordergroups.to_sql}) AS ordergroups ON ordergroups.user_id = users.id")
        .select('users.*, ordergroups.id AS ordergroup_id, ordergroups.name AS ordergroup_name')
  end

  def orders_with_group_order_articles(order_ids)
    Order.where(id: order_ids)
         .includes(:supplier, :comments,
                   order_articles: [:article_version, { group_order_articles: { group_order: :ordergroup } }])
  end

  def recent_orders
    Order.where(state: FINISHED_STATES, pickup: pickup_range).includes(:supplier)
  end

  def update_units_received(order_article_ids)
    OrderArticle.where(id: order_article_ids).find_each do |oa|
      oa.update!(units_received: GroupOrderArticle.where(order_article_id: oa.id).sum(:result))
    end
  end

  def open_orders_range
    Time.current.weeks_ago(1)..Time.current.next_year
  end

  def pickup_range
    Time.current.weeks_ago(params.fetch(:weeks, DEFAULT_WEEKS).to_i)..Time.current.weeks_since(1)
  end

  # --- JSON (key order kept identical to the original controller) ---

  def group_order_json(group_order)
    order = group_order.order
    {
      id: group_order.id,
      ends: order.ends,
      pickup: order.pickup,
      state: order.state,
      order_id: order.id,
      name: order.name,
      supplier_note: supplier_note(order),
      articles: group_order.group_order_articles.map do |goa|
        article = goa.order_article.article_version
        {
          id: goa.id,
          name: article.name,
          unit: article.unit,
          price: article.price,
          deposit: article.deposit,
          ordered: goa.quantity,
          tolerance: goa.tolerance,
          received: goa.result
        }
      end,
      comments: order.comments
    }
  end

  def order_json(order)
    order_summary_json(order).merge(
      articles: order.order_articles.select { |oa| oa.group_order_articles.any? }.map do |oa|
        {
          id: oa.id,
          name: oa.article_version.name,
          unit: oa.article_version.unit,
          price: oa.article_version.price,
          deposit: oa.article_version.deposit,
          grouporders: oa.group_order_articles.map do |goa|
            {
              id: goa.id,
              ordergroup_name: goa.group_order.ordergroup ? goa.group_order.ordergroup.name : 'none',
              ordered: goa.quantity,
              tolerance: goa.tolerance,
              received: goa.result
            }
          end
        }
      end,
      comments: order.comments
    )
  end

  def order_summary_json(order)
    {
      id: order.id,
      name: order.name,
      state: order.state,
      ends: order.ends,
      pickup: order.pickup,
      supplier_note: supplier_note(order)
    }
  end

  def supplier_note(order)
    order.supplier ? order.supplier.note : ''
  end

  def user_json(user)
    {
      id: user.id,
      name: user.name,
      email: user.email,
      locale: user.locale,
      ordergroup_id: user[:ordergroup_id],
      ordergroup_name: user[:ordergroup_name]
    }
  end
end
