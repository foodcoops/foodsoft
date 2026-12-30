# Fills an EMPTY Foodsoft development database with the sample data for the screenshots.
# See README.md. Usage: rails runner sample_data.rb [language]
require 'yaml'

abort 'Only for the development environment!' unless Rails.env.development?
abort 'The database is not empty. See README.md.' if User.any?

lang = ARGV[0] || 'de'
T = YAML.load_file(File.join(__dir__, "texts.#{lang}.yml"), symbolize_names: true)
I18n.locale = lang
ActiveJob::Base.queue_adapter = :test # don't send e-mails
srand 1

FoodsoftConfig[:name] = T[:foodcoop]
FoodsoftConfig[:contact] = T[:address].stringify_keys.merge('email' => 'info@foodcoop.example', 'phone' => '01234 56789')
{ default_locale: lang, use_self_service: true, use_iban: true, tolerance_is_costly: false, price_markup: 0,
  tax_default: 0, use_messages: true, use_wiki: true, use_polls: true, use_documents: true, use_apple_points: false,
  order_schedule: { 'ends' => { 'recurr' => 'FREQ=WEEKLY;BYDAY=WE', 'time' => '18:00' } } }.each { |k, v| FoodsoftConfig[k] = v }

(ArticleUnitsLib::DEFAULT_PIECE_UNIT_CODES + ArticleUnitsLib::DEFAULT_METRIC_SCALAR_UNIT_CODES).each { |u| ArticleUnit.create!(unit: u) }

## Members

all_roles = %i[role_admin role_finance role_article_meta role_pickups role_suppliers role_orders role_invoices].index_with(true)
workgroups = {
  admin: all_roles, orders: { role_orders: true, role_pickups: true },
  finance: { role_finance: true, role_invoices: true }, stock: { role_suppliers: true, role_article_meta: true }
}.to_h { |k, roles| [k, Workgroup.create!(name: T[:workgroups][k], **roles)] }

groups = T[:groups].transform_values { |name| Ordergroup.create!(name: name, contact_person: name, contact_phone: '01234 56789', contact_address: "#{T[:address][:street]}, #{T[:address][:city]}") }
members = { anton: :anton, susi: :family, fritz: :family, franz: :franz, heli: :flat, anna: :flat, sevi: :flat }
users = members.each_with_index.to_h do |(k, group), i|
  first, last = T[:users][k]
  u = User.create!(nick: k.to_s, first_name: first, last_name: last, email: "#{k}@foodcoop.example", password: 'secret', phone: "01234 #{56_700 + i}")
  Membership.create!(user: u, group: groups[group])
  u.settings.profile = { 'language' => lang, 'phone_is_public' => true, 'email_is_public' => true, 'name_is_public' => true }
  u.settings.notify = { 'upcoming_tasks' => true }
  u.settings.messages = { 'send_as_email' => true }
  [k, u]
end
{ admin: :anton, orders: :heli, finance: :anna, stock: :fritz }.each { |wg, u| Membership.create!(user: users[u], group: workgroups[wg]) }
groups.transform_values!(&:reload)
admin = users[:anton]

## Finances

classes = T[:transaction_classes].transform_values { |n| FinancialTransactionClass.create!(name: n) }
gateway = BankGateway.create!(name: 'Bankproxy', url: 'https://bankproxy.example.org/')
account = BankAccount.create!(name: T[:bank_account], iban: 'DE02120300000000202051', bank_gateway: gateway, balance: 2345.67, last_import: 1.day.ago)
types = T[:transaction_types].to_h { |k, (name, short)| [k, FinancialTransactionType.create!(name: name, name_short: short, financial_transaction_class: classes[k], bank_account: account)] }
groups.each_with_index do |(_, g), i|
  t = g.add_financial_transaction!(150 + (i * 50), T[:notes][:topup], admin, types[:credit])
  t.update_columns(created_on: (30 - i).days.ago)
  g.add_financial_transaction!(24, T[:notes][:fee], admin, types[:fee]).update_columns(created_on: 25.days.ago)
end
FinancialTransaction.create!(amount: -120, note: T[:notes][:insurance], user: admin, financial_transaction_type: types[:fee])

cats = T[:supplier_categories].to_h { |k, n| [k, SupplierCategory.create!(name: n, financial_transaction_class: classes[k == :goods ? :credit : :fee], bank_account: account)] }

## Suppliers and articles

categories = T[:categories].transform_values { |n| ArticleCategory.create!(name: n) }
ArticleCategory.create!(name: T[:other])
suppliers = T[:suppliers].each_with_index.to_h do |(k, name), i|
  [k, Supplier.create!(name: name, supplier_category: cats[:goods], address: "#{T[:address][:street].sub(/\d+/, (i + 2).to_s)}, #{T[:address][:zip_code]} #{T[:address][:city]}",
                       phone: "01234 #{11_000 + i}", email: "#{k}@supplier.example", contact_person: k == :apple ? T[:contact_person] : nil, delivery_days: T[:delivery_days],
                       iban: k == :apple ? 'DE75512108001245126199' : nil, min_order_quantity: k == :vegetable ? '100 €' : nil,
                       unit_migration_completed: k == :mill ? nil : Time.now)]
end

# units: [supplier order unit, member unit, member step, billing unit, price unit], ratios: content of the supplier unit
article = lambda do |supplier, key, category, price, units, ratios = [], klass: Article, **more|
  sup, mem, step, bill, price_unit = units
  a = klass.new(supplier: suppliers[supplier])
  a.save!(validate: false)
  v = a.article_versions.build({ name: T[:articles][key], article_category: categories[category], price: price, tax: 0, deposit: 0, note: T[:article_notes][key],
                                 supplier_order_unit: sup, group_order_unit: mem, group_order_granularity: step, billing_unit: bill, price_unit: price_unit, origin: T[:origin] }.merge(more))
  ratios.each_with_index { |(q, u), i| v.article_unit_ratios.build(sort: i + 1, quantity: q, unit: u) }
  v.save!
  klass.find(a.id)
end
piece = ['XPP', 'XPP', 1, 'XPP', 'XPP']
glass = ['XJR', 'XJR', 1, 'XJR', 'XJR']
kilo = ['KGM', 'KGM', 0.5, 'KGM', 'KGM']

article[:apple, :apples, :fruit, 2.4, kilo, order_number: '101']
article[:apple, :pears, :fruit, 2.9, kilo, order_number: '102']
article[:apple, :cider, :drinks, 15, ['XCR', 'XBO', 1, 'XBO', 'XCR'], [[6, 'XBO'], [6, 'LTR']], order_number: '201', deposit: 1.8]
article[:apple, :juice, :drinks, 13.2, ['XCR', 'XBO', 1, 'XBO', 'XCR'], [[6, 'XBO'], [6, 'LTR']], order_number: '202', deposit: 1.8]
article[:bakery, :rye, :bread, 5.5, piece, [[1, 'KGM']]]
article[:bakery, :wheat, :bread, 4.8, piece, [[1, 'KGM']]]
article[:bakery, :rolls, :bread, 0.7, piece]
article[:vegetable, :carrots, :vegetables, 1.9, kilo]
article[:vegetable, :potatoes, :vegetables, 35, ['XSA', 'KGM', 1, 'KGM', 'XSA'], [[25, 'KGM']]]
article[:vegetable, :squash, :vegetables, 3.2, piece, [[1.2, 'KGM']]]
article[:vegetable, :cabbage, :vegetables, 3, ['XPP', 'XPP', 1, 'KGM', 'XPP'], [[2, 'KGM']]]
article[:vegetable, :eggs, :vegetables, 4.2, ['XPK', 'XPP', 1, 'XPP', 'XPK'], [[10, 'XPP']]]
article[:vegetable, :gherkins, :preserved, 3.9, glass, [[720, 'GRM']], deposit: 0.5]
article[:vegetable, :pumpkin, :preserved, 4.2, glass, [[720, 'GRM']], deposit: 0.5]
article[:vegetable, :vinegar, :vinegar, 3.5, ['XBO', 'XBO', 1, 'XBO', 'XBO'], [[0.5, 'LTR']]]
article[:import, :coffee, :coffee, 45, ['XCT', 'XPK', 1, 'XPK', 'XCT'], [[6, 'XPK'], [3, 'KGM']], order_number: 'K-500']
article[:import, :chocolate, :coffee, 24, ['XCT', 'XPP', 1, 'XPP', 'XCT'], [[12, 'XPP'], [1.2, 'KGM']], order_number: 'S-070']
article[:import, :tea, :coffee, 3.4, ['XPK', 'XPK', 1, 'XPK', 'XPK'], [[40, 'GRM']], order_number: 'T-040']
article[:brewery, :beer, :drinks, 18, ['XCR', 'XBO', 1, 'XBO', 'XCR'], [[20, 'XBO'], [10, 'LTR']], order_number: '1', deposit: 3, minimum_order_quantity: 2]
article[:brewery, :lemonade, :drinks, 16, ['XCR', 'XBO', 1, 'XBO', 'XCR'], [[20, 'XBO'], [10, 'LTR']], order_number: '2', deposit: 3]
# as the database migration leaves them: free text units
{ flour: [10, 1.2], oats: [6, 2.1], spelt: [1, 2.4], semolina: [1, 1.5], bran: [1, 1.1], oil: [1, 4.9] }.each do |k, (pack, price)|
  text = T[:old_units][k]
  article[:mill, k, :dry, price * pack, [nil, pack > 1 ? 'XPP' : nil, 1, pack > 1 ? 'XPP' : nil, pack > 1 ? 'XPP' : nil], pack > 1 ? [[pack, 'XPP']] : [], unit: pack > 1 ? "#{pack}x#{text}" : text]
end
stock = [article[:import, :coffee, :coffee, 7.9, ['XPK', 'XPK', 1, 'XPK', 'XPK'], [[500, 'GRM']], klass: StockArticle],
         article[:import, :chocolate, :coffee, 2.2, piece, [[100, 'GRM']], klass: StockArticle]]
delivery = Delivery.new(supplier: suppliers[:import], date: 10.days.ago)
delivery.stock_changes.build(stock.zip([48, 30]).map { |a, q| { stock_article: a, quantity: q } })
delivery.save!

suppliers[:apple].update!(external_uuid: '3f0c2f9e-8f2b-4c1d-9a57-6d2f5be1a7c4')
suppliers[:shared].update!(shared_sync_method: 'all_unavailable', remote_auto_sync: true,
                           supplier_remote_source: "http://localhost:3000/#{FoodsoftConfig[:default_scope]}/api/v2/shared_suppliers/#{suppliers[:apple].external_uuid}/articles")

## Orders

# wishes: {article => [[quantity, tolerance] for each group]}
order = lambda do |supplier, wishes, starts, ends, **more|
  s = suppliers[supplier]
  o = Order.create!(supplier: s, starts: starts, ends: ends, pickup: (ends + 2.days).to_date, created_by: admin, updated_by: admin,
                    article_ids: (s ? s.articles.where(type: nil) : stock).map { |a| a.id.to_s }, **more)
  groups.values.each_with_index do |g, i|
    mine = wishes.to_h { |k, list| [T[:articles][k], list[i]] }.compact
    next if mine.empty?

    go = GroupOrder.create!(order: o, ordergroup: g, updated_by: g.users.first)
    o.order_articles.each do |oa|
      quantity, tolerance = mine[oa.article_version.name]
      GroupOrderArticle.create!(group_order: go, order_article: oa).update_quantities(quantity, tolerance || 0) if quantity
    end
  end
  o.order_articles.reload.each(&:update_results!)
  o.group_orders.reload.each(&:update_price!)
  o
end
finish = lambda do |o, ends|
  o = Order.find(o.id)
  o.finish!(admin)
  o.update_columns(ends: ends)
  o
end
receive = lambda do |o, received = {}|
  o.order_articles.reload.each do |oa|
    n = received.find { |k, _| T[:articles][k] == oa.article_version.name }&.last || oa.units_to_order
    oa.update!(units_received: n)
  end
  o.update!(state: 'received')
end
eve = ->(days) { days.days.from_now.change(hour: 18) }

none = nil
closed = finish[order[:bakery, { rye: [[1], [2], none, [1]], wheat: [none, [1], [1], none] }, 17.days.ago, 14.days.ago], eve[-14]]
receive[closed]
invoice = lambda do |s, number, amount, orders, paid: nil, **more|
  Invoice.create!(supplier: suppliers[s], number: number, date: (paid || Date.current) - 1, paid_on: paid, amount: amount, created_by: admin, orders: orders, **more)
end
invoice[:bakery, 'B-2231', 31.6, [closed], paid: 10.days.ago.to_date]
Order.find(closed.id).close!(admin, types[:credit])

received = finish[order[:apple, { apples: [[2], [2], none, [1]], cider: [[2], [3], [1], none], juice: [none, [2], [1], [3]] }, 9.days.ago, 6.days.ago], eve[-6]]
receive[received, apples: 5.4]
invoice[:apple, '2107', 45.36, [received]]

finish[order[:vegetable, { carrots: [[1], [1.5], [0.5], [2]], potatoes: [[8], [5, 2], [6], [4, 2]], cabbage: [[1], none, [1], none], eggs: [[10], [6], none, [4]], gherkins: [none, [2], none, [1]] },
             5.days.ago, 2.days.ago], eve[-2]]

order[:apple, { apples: [[1.5], [2], none, [1]], juice: [[2], [2, 1], none, none] }, 1.day.ago, eve[3]]
order[:bakery, { rye: [[1], [1], none, [2]] }, 1.day.ago, eve[2]]
open_order = order[:vegetable, { carrots: [[1], [1], none, none], potatoes: [[8], [5, 3], [6], none], eggs: [[6], [6], none, none], gherkins: [none, [1], none, none] }, 1.day.ago, eve[4], note: T[:order_note]]
OrderComment.create!(order: open_order, user: admin, text: T[:order_comment])
order[nil, { coffee: [none, [1], none, none] }, 2.days.ago, eve[6]] # from the stock
order[:brewery, { beer: [[15], [10, 5], none, none] }, 1.day.ago, eve[5]]

groups[:family].add_financial_transaction!(6, T[:notes][:refund], users[:susi], types[:credit])

## Bank transactions

[[100, "FS#{groups[:family].id}.#{users[:susi].id}G100", 4], [-31.6, 'B-2231', 10], [50, "FS#{groups[:franz].id}.#{users[:franz].id}G50", 2]].each_with_index do |(amount, ref, days), i|
  BankTransaction.create!(bank_account: account, external_id: i + 1, date: days.days.ago, amount: amount, iban: 'DE75512108001245126199', reference: ref, text: ref)
end

## Tasks, messages, polls, wiki, links, documents

weekly = PeriodicTaskGroup.create!
[2, 9, 16].each_with_index do |days, i|
  t = Task.create!(name: T[:tasks][:sort], description: T[:tasks][:sort_description], due_date: days.days.from_now, duration: 2, required_users: 3, created_by: admin, periodic_task_group: weekly)
  [%i[susi franz], %i[anna], []][i].each { |u| Assignment.create!(task: t, user: users[u], accepted: true) }
end
weekly.update!(next_task_date: 23.days.from_now)
t = Task.create!(name: T[:tasks][:fetch], due_date: 3.days.from_now, duration: 1, required_users: 1, created_by: admin)
Assignment.create!(task: t, user: users[:heli], accepted: true)
Task.create!(name: T[:tasks][:clean], due_date: 12.days.from_now, duration: 3, required_users: 2, created_by: admin, workgroup: workgroups[:stock])

messages = T[:messages].each_with_index.map do |(subject, body), i|
  m = Message.new(subject: subject, body: body, sender: users.values[i], send_method: 'all')
  m.save!
  m.update_columns(created_at: (4 - i).days.ago)
  m
end
Message.new(subject: "Re: #{messages.last.subject}", body: T[:reply], sender: users[:heli], send_method: 'all', reply_to: messages.last.id).save!
T[:message_groups].each { |n| Messagegroup.create!(name: n) }

T[:polls].each do |kind, (name, description, choices)|
  method = kind == :attendance ? :points : kind
  range = method.to_s.include?('points') ? { min_points: 0, max_points: 10 } : {}
  Poll.create!(name: name, description: description, choices: choices, voting_method: method, created_by: admin, starts: 1.day.ago, ends: 7.days.from_now, multi_select_count: kind == :multi_select ? 3 : 0, **range)
end

T[:wiki].each_value { |title, body| Page.create!(title: title, body: body, user: admin) }
T[:links].each { |name, url| Link.create!(name: name, url: url) }

puts 'Sample data created. Log in as anton, susi, fritz, franz, heli, anna or sevi, password: secret'
