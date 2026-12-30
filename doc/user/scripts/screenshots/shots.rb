# What each screenshot shows. The name is the file name in public/uploads-<language>.
# Pages are found through ids and classes, not through texts, so that this works in every language.

# One line per screenshot, where possible
# rubocop:disable Style/Semicolon

def supplier(key) = Supplier.find_by!(name: T[:suppliers][key])
def article(sup, key) = supplier(sup).articles.where(type: nil).find { |a| a.name == T[:articles][key] }
def order(sup, state) = Order.where(supplier: sup && supplier(sup), state: state).last!
def group(key) = Ordergroup.find_by!(name: T[:groups][key])
def order_article(order, key) = order.order_articles.find { |oa| oa.article_version.name == T[:articles][key] }
def poll(key) = Poll.find_by!(name: T[:polls][key][0])

MODAL = '#modalContainer .modal-content, .modal.in .modal-content'.freeze
USER_MENU = '.nav-pills > li.dropdown'.freeze
HEADER = '.logo, .nav-pills, .navbar'.freeze

# The menu entry with a link to this path
def menu(path) = "document.querySelector('.navbar a[href$=\"/#{path}\"]').closest('.dropdown')"

class Shooter
  def open_main_menu(path)
    js("(() => { const li = #{menu(path)}; li.classList.add('open'); li.querySelector('.dropdown-menu').classList.add('shot-menu'); })()")
  end

  # Makes the window as high as the page, so that bars at the bottom of the window are at the end of the page
  def fit(width: 1000)
    h = js('Math.max(document.body.scrollHeight, document.querySelector("#main") ? document.querySelector("#main").getBoundingClientRect().bottom + scrollY + 60 : 0)')
    page.command('Emulation.setDeviceMetricsOverride', width: width, height: h.ceil, deviceScaleFactor: SCALE, mobile: width < 500)
    sleep 0.5
  end

  # Shows a list with all its options, as browsers without a window can't open it
  def open_select(selector) = js("(() => { const s = document.querySelector(#{selector.to_json}); s.size = s.options.length; s.style.height = 'auto'; s.style.width = 'auto'; })()")
end

## Navigation

shot('usage-navigation-menues-standard', user: 'susi') { |n| visit(''); open_main_menu('group_orders'); shoot n, pad: 0, max_height: 420 }
shot('usage-navigation-menu1breit', user: 'susi') { |n| visit(''); shoot n, clip: HEADER, mark: '.nav-pills', pad: 6 }
shot('usage-navigation-menu2schmal', user: 'susi') { |n| visit('', width: 420); shoot n, clip: HEADER, mark: '.navbar-toggle', pad: 6 }
shot('usage-navigation-menu3schmal-ausgeklappt', user: 'susi') { |n| visit('', width: 420); click('.navbar-toggle'); shoot n, clip: HEADER, pad: 6 }
shot('usage-navigation-direkt-zu', user: 'susi') { |n| visit(''); shoot n, clip: '#main .col-md-3 .well, #main .col-md-3, .sidebar-nav', max_height: 400 }
shot('usage-navigation-listen-navigation') { |n| visit('finance/transactions?per_page=2'); shoot n, clip: '.pagination, .btn-group:has(a[href*="per_page"]), .btn-group:has([data-per-page])' }
shot('usage-navigation-abmelden', user: 'susi') { |n| visit(''); open_menu(USER_MENU); shoot n, clip: '.logo, .nav-pills, .nav-pills .dropdown-menu', mark: '.nav-pills a[href$="/logout"]' }
shot('admin-general-menues-admin') { |n| visit(''); open_main_menu('suppliers'); shoot n, clip: '.logo, .nav-pills, .navbar, .shot-menu' }

## Profile and ordergroup

shot('usage-profile-ordergroup-meine-bestellgruppe2', user: 'susi') { |n| visit(''); open_menu(USER_MENU); shoot n, clip: '.logo, .nav-pills, .nav-pills .dropdown-menu', mark: '.nav-pills .dropdown-menu' }
shot('usage-profile-ordergroup-profildaten1', user: 'susi') { |n| visit('home/profile', width: 1200); shoot n, clip: '#main form' }
shot('usage-profile-ordergroup-profildaten2', user: 'anna') { |n| visit('home/profile', width: 1200); shoot n, clip: '#main .col-md-5, #main .col-md-6:has(a[href*="invites"]), #main .col-md-4:has(a[href*="invites"])' }
shot('usage-profile-ordergroup-kontoauszug', user: 'susi') { |n| visit('home/ordergroup', width: 1200); shoot n, clip: '#main', max_height: 700 }
shot('usage-profile-ordergroup-zr-rechner1', user: 'susi') { |n| visit('home/reference_calculator'); fill('#main input[type=number]', 100); shoot n, clip: '#main', mark: 'b.reference' }

## Ordering

shot('usage-order-bestellen', user: 'susi') { |n| visit('group_orders', width: 1200); shoot n, clip: '#main', max_height: 700 }
shot('usage-order-bestellen2', user: 'susi') { |n| visit("group_orders/#{GroupOrder.find_by!(ordergroup: group(:family), order: order(:vegetable, 'open')).id}/edit?order_id=#{order(:vegetable, 'open').id}"); fit; shoot n, clip: '#main, #total-sum, .group_order_form' }
shot('usage-order-einheiten-umrechnen', user: 'susi') do |n|
  oa = order_article(order(:vegetable, 'open'), :squash)
  visit("group_orders/new?order_id=#{oa.order_id}")
  fit
  row = "tr:has([name*='[#{oa.id}]'], [id$='_#{oa.id}'])"
  click("#{row} .conversion-popover-opener")
  js("document.querySelector('#order-footer').style.display = 'none'")
  shoot n, clip: "#{row}, .popover"
end
shot('usage-order-bestellen-smartphone', user: 'susi') { |n| visit("group_orders/new?order_id=#{order(:vegetable, 'open').id}", width: 420, height: 850); shoot n, pad: 0, max_height: 850, max_width: 420 }
shot('usage-order-selbstbedienung', user: 'susi') { |n| visit('self_service'); shoot n, clip: '#main', max_height: 560 }
shot('usage-order-selbstbedienung-transaktionen', user: 'susi') { |n| visit('self_service'); click('.nav-tabs li:last-child a'); shoot n, clip: '#main', max_height: 560 }

## Communication

shot('usage-communication-nachrichten', user: 'susi') { |n| visit('messages'); open_main_menu('message_threads'); shoot n, pad: 0, max_height: 520 }
shot('usage-communication-nachrichten2', user: 'susi') { |n| visit('messages'); shoot n, clip: '#main .btn-toolbar .btn-group, #main .btn-group:has(a[href*="message_threads"])', pad: 5 }
shot('usage-communication-nachricht-neu', user: 'susi') { |n| visit('messages/new', width: 1200); fit(width: 1200); shoot n, clip: '#main' }
shot('usage-communication-mitglieder', user: 'susi') { |n| visit('foodcoop/users'); shoot n, clip: '#main' }
shot('usage-communication-mitglieder-wg', user: 'susi') { |n| visit('foodcoop/users'); fill('#ordergroup_name, input[name=ordergroup_name]', T[:group_search]); js("$('#main form').submit()"); settle; shoot n, clip: '#main' }
shot('usage-communication-umfrage-erstellen', user: 'susi') { |n| visit('polls/new'); open_select('#poll_voting_method'); shoot n, clip: '#main' }
{ termin: :event, einzelauswahl: :single_select, mehrfachauswahl: :multi_select, punkte: :points, teilnahme: :attendance, widerstandspunkte: :resistance_points }.each do |file, key|
  shot("usage-communication-umfrage-#{file}", user: 'susi') { |n| visit("polls/#{poll(key).id}/vote"); shoot n, clip: '#main' }
end

## Tasks, wiki

shot('usage-tasks-cooperate-aufgaben-offen', user: 'susi') { |n| visit(''); shoot n, clip: '#main section:has(a[href$="/tasks"]), #main table:has(a[href*="/tasks/"])' }
shot('usage-tasks-cooperate-aufgaben1', user: 'susi') { |n| visit('tasks'); shoot n, clip: '#main' }
shot('usage-tasks-cooperate-aufgabe2', user: 'susi') { |n| visit("tasks/#{Task.where.not(periodic_task_group: nil).first.id}"); shoot n, clip: '#main' }
shot('usage-sharedocuments-wiki-example1-source', user: 'susi') { |n| visit("pages/#{Page.last.id}/edit"); shoot n, clip: '#page_body', max_height: 200 }
shot('usage-sharedocuments-wiki-example1-result', user: 'susi') { |n| visit("pages/#{Page.last.id}"); shoot n, clip: '#wikiContent' }

## Suppliers and articles

shot('admin-suppliers-lieferantin-neu') { |n| visit('suppliers/new'); shoot n, clip: '#main' }
shot('admin-suppliers-neuer-artikel') { |n| visit("suppliers/#{supplier(:vegetable).id}/articles", height: 1300); click('a[href$="/articles/new"]'); shoot n, clip: MODAL }
shot('admin-suppliers-prod-artikel-bearbeiten') { |n| visit("suppliers/#{supplier(:apple).id}/articles", width: 1200); shoot n, clip: '#main', mark: '#main tbody a[href$="/edit"]' }
shot('admin-suppliers-bestellung-kategorien', user: 'franz') { |n| visit("group_orders/new?order_id=#{order(:vegetable, 'open').id}"); fit; js("document.querySelector('#order-footer').style.display = 'none'"); shoot n, clip: 'form.group_order_form tr' }
shot('admin-suppliers-artikel-hochladen') { |n| visit("suppliers/#{supplier(:apple).id}/articles/upload", width: 1200); shoot n, clip: '#main' }
%i[cider apples cabbage potatoes].zip(%i[apple apple vegetable vegetable], %w[kiste gewicht stueck sack]).each do |key, sup, file|
  shot("admin-article-units-#{file}") { |n| visit("suppliers/#{supplier(sup).id}/articles", height: 1300); click("a[href$='/articles/#{article(sup, key).id}/edit']"); shoot n, clip: MODAL }
end
shot('admin-article-units-alle-bearbeiten') { |n| visit("suppliers/#{supplier(:apple).id}/articles/edit_all", width: 1300); shoot n, clip: '#main' }
shot('admin-article-units-liste') { |n| visit('article_units'); shoot n, clip: '#main', max_height: 700 }
shot('admin-article-units-migration') { |n| visit("suppliers/#{supplier(:mill).id}/articles/migrate_units", width: 1200); shoot n, clip: '#main' }
shot('admin-shared-suppliers-teilen') { |n| visit("suppliers/#{supplier(:apple).id}", width: 1200); shoot n, clip: '#main' }
shot('admin-shared-suppliers-quelle') { |n| visit("suppliers/#{supplier(:shared).id}/edit"); shoot n, clip: '.form-group:has(#supplier_supplier_remote_source), .form-group:has(#supplier_shared_sync_method), .form-group:has(#supplier_remote_auto_sync)' }
shot('admin-shared-suppliers-synchronisieren') { |n| visit("suppliers/#{supplier(:shared).id}/articles", width: 1200); click('form[action$="/articles/sync"] [type=submit], a[href$="/articles/sync"]'); shoot n, clip: '#main', max_height: 900 }

## Orders

shot('admin-orders-bestellung-anlegen1') { |n| visit('orders'); click('#main .btn-group .dropdown-toggle'); shoot n, pad: 0, max_height: 560 }
shot('admin-orders-lagerbestellung') { |n| visit('stock_articles', width: 1200); shoot n, clip: '#main', mark: 'a[href*="orders/new"]' }
shot('admin-orders-neu-details') { |n| visit("orders/#{order(:vegetable, 'open').id}/edit"); shoot n, clip: '#main', max_height: 460 }
shot('admin-orders-bestellung-anlegen-endaktion') { |n| visit("orders/new?supplier_id=#{supplier(:apple).id}"); open_select('#order_end_action'); shoot n, clip: '#main' }
shot('admin-orders-neu-details-notiz', user: 'susi') { |n| visit("group_orders/new?order_id=#{order(:vegetable, 'open').id}"); shoot n, clip: '#main .well.pull-left', mark: '#main .well.pull-left dd' }
shot('admin-orders-anzeigen') { |n| visit("orders/#{order(:vegetable, 'finished').id}", width: 1200); shoot n, clip: '#main', max_height: 720 }
shot('admin-orders-lagerbestellung2') { |n| visit("orders/#{order(:vegetable, 'open').id}", width: 1200); shoot n, clip: '#main', mark: '#main a[href*="stock_order"]', max_height: 460 }
shot('admin-orders-bestellung-download') { |n| visit("orders/#{order(:vegetable, 'finished').id}", width: 1200); click('#main .well-small .dropdown-toggle'); shoot n, clip: '#main', max_height: 620 }
shot('admin-orders-empfang') { |n| visit("orders/#{order(:vegetable, 'finished').id}/receive", width: 1200); shoot n, clip: '#main' }
shot('admin-orders-bestellung-anpassen') { |n| visit("orders/#{order(:apple, 'received').id}?view=articles", width: 1200); settle; shoot n, clip: '#articles_table tr' }
{ faxpdf: 'fax', gruppenpdf: 'by_groups', artikelpdf: 'by_articles', 'matrixpdf-2': 'matrix' }.each do |file, kind|
  shot("admin-orders-#{file}") { |n| pdf n, "Order#{kind.camelize}".constantize.new(order(:vegetable, 'finished')).to_pdf, page: kind == 'matrix' ? 2 : 1 }
end
shot('admin-orders-bestellung-anpassen-pdf') do |n|
  Order.transaction do # as if the additional apples had been given to one of the groups
    order_article(order(:apple, 'received'), :apples).group_order_articles.max_by(&:id).update!(result: 1.4)
    pdf n, OrderByArticles.new(order(:apple, 'received')).to_pdf
    raise ActiveRecord::Rollback
  end
end
# Shows what the script in the page about JavaScript adds
shot('admin-orders-pickup-links') do |n|
  visit("orders/#{order(:apple, 'received').id}", width: 800)
  after, text = T[:pickup_link].values_at(:after, :text)
  link = " (<a id=\"shot-link\" href=\"#\">#{text}</a>)"
  js("(() => { const p = document.querySelector('#main .well p'); const after = #{after.to_json}, link = #{link.to_json}; p.innerHTML = after ? p.innerHTML.replace(after, after + link) : p.innerHTML + link; })()")
  shoot n, clip: '#main .well.alert', mark: '#shot-link'
end

## Billing

shot('abrechnung') { |n| visit("finance/balancing/new?order_id=#{order(:apple, 'received').id}", width: 1300); click("#order_article_#{order_article(order(:apple, 'received'), :apples).id} td.name a"); shoot n, clip: '#main' }
shot('admin-orders-artikel-abrechnen') { |n| visit("finance/balancing/new?order_id=#{order(:apple, 'received').id}", width: 1300, height: 1300); click('#result_table tr a[href$="/edit"]'); shoot n, clip: MODAL }
shot('admin-finances-order-transportkosten-bearbeiten1') do |n|
  visit("finance/balancing/new?order_id=#{order(:apple, 'received').id}", width: 1300)
  click('.ordered-articles thead .dropdown-toggle')
  js("document.querySelector('.ordered-articles thead .dropdown-menu').classList.add('dropdown-menu-right')")
  shoot n, clip: '.ordered-articles, .ordered-articles thead .dropdown-menu', mark: '.ordered-articles thead .dropdown-menu a[href*=transport]'
end
shot('admin-finances-order-transportkosten-bearbeiten2') { |n| visit("finance/balancing/new?order_id=#{order(:apple, 'received').id}", width: 1300); click('.ordered-articles thead .dropdown-toggle'); click('a[href*=transport]'); fill('#order_transport', 10); shoot n, clip: MODAL }

## Finances

shot('admin-finances-accounts-transaktionsklasse-erstellen') { |n| visit('admin/finances', width: 1200); click('a[href$="/financial_transaction_classes/new"]'); shoot n, clip: MODAL }
shot('admin-finances-accounts-kontotransaktionstyp-erstellen') { |n| visit('admin/finances', width: 1200); click('a[href*="/financial_transaction_types/new"]'); shoot n, clip: MODAL }
shot('admin-finances-invoices-rechnung-beispiel-fs') { |n| visit("finance/invoices/#{Invoice.last.id}/edit"); shoot n, clip: '#main', max_width: 700 }
shot('admin-finances-invoices-date') { |n| visit('finance/invoices/new'); js("$('#invoice_date').datepicker('show')"); sleep 0.5; shoot n, clip: '#invoice_date, .datepicker' }
shot('admin-finances-invoices-anzeigen') { |n| visit("finance/invoices/#{Invoice.last.id}"); shoot n, clip: '#main' }
# The same order and invoice with 10 euros for the transport
shot('admin-finances-order-transportkosten-rechnung') do |n|
  apple = order(:apple, 'received')
  invoice = apple.invoice
  amount = invoice.amount
  apple.update!(transport: 10, transport_distribution: 2)
  invoice.update!(amount: amount + 10)
  visit("finance/balancing/new?order_id=#{apple.id}", width: 1300)
  shoot n.sub('rechnung', 'bestellung-abrechnen'), clip: '#main'
  visit("finance/invoices/#{invoice.id}")
  shoot n, clip: '#main', max_width: 700
  visit('finance/invoices/unpaid')
  shoot n.sub('rechnung', 'unbezahlte-rechnungen'), clip: '#main'
ensure
  invoice&.update!(amount: amount)
  apple&.update!(transport: nil, transport_distribution: 0)
  apple&.group_orders&.update_all(transport: nil)
end
shot('admin-finances-bank-accounts-bankkonto') { |n| visit("finance/bank_accounts/#{BankAccount.first.id}/bank_transactions", width: 1200); shoot n, clip: '#main' }
shot('admin-finances-bank-accounts-konto-anlegen') { |n| visit('admin/finances', width: 1200, height: 1100); click('a[href$="/bank_accounts/new"]'); shoot n, clip: MODAL }
shot('admin-finances-bank-accounts-neue-kontotransaktion0') { |n| visit("finance/links/#{link_id}"); shoot n, clip: '#main .btn-toolbar' }
shot('admin-finances-bank-accounts-neue-kontotransaktion1') { |n| visit("finance/links/#{link_id}"); click('#main .dropdown-toggle'); shoot n, clip: '#main .btn-toolbar, #main .dropdown-menu' }
shot('admin-finances-bank-accounts-neue-kontotransaktion2') { |n| visit("finance/links/#{link_id}"); click('#main .dropdown-toggle'); click('#main .dropdown-menu a[href*="new_financial_transaction"]'); shoot n, clip: MODAL }

## Tutorial about the tolerance

# One order, in which the groups change their amounts again and again. Takes all pictures of the tutorial in one go.
shot('tutorials-toleranz') do |name|
  Order.where(note: 'tutorial').destroy_all
  eggs = Order.create!(supplier: supplier(:vegetable), starts: 1.day.ago, ends: 3.days.from_now, note: 'tutorial', created_by: User.first, updated_by: User.first, article_ids: [article(:vegetable, :eggs).id.to_s])
  number = 0
  picture = ->(clip) { shoot format("#{name}-%02d", number += 1), clip: clip, pad: 6 }
  form = lambda do |nick, group_key, *amounts|
    as(nick)
    mine = GroupOrder.uncached { GroupOrder.find_by(order: eggs, ordergroup: group(group_key)) }
    visit(mine ? "group_orders/#{mine.id}/edit?order_id=#{eggs.id}" : "group_orders/new?order_id=#{eggs.id}")
    picture['form.group_order_form thead, tr.order-article > td'] if amounts.empty?
    amounts.each do |quantity, tolerance|
      fill('.goa-quantity', quantity)
      fill('.goa-tolerance', tolerance)
      picture['form.group_order_form thead, tr.order-article > td']
    end
    next if amounts.empty?

    sleep 1.1 # who ordered first counts, in seconds
    js("document.querySelector('#submit_button').click()")
    settle
    sleep 0.5
  end
  result = lambda do |nick, group_key|
    as(nick)
    visit("group_orders/#{GroupOrder.uncached { GroupOrder.find_by!(order: eggs, ordergroup: group(group_key)) }.id}")
    picture['#main table:has(.order-article), #main table']
  end
  overview = lambda do
    as('anton')
    visit("orders/#{eggs.id}?view=articles")
    picture['#articles_table tr']
  end

  form['anton', :anton]
  form['anton', :anton, [1, 0], [1, 1]]
  result['anton', :anton]
  form['susi', :family]
  form['susi', :family, [2, 3]]
  form['franz', :franz, [2, 0], [2, 1], [2, 2], [3, 2]]
  result['franz', :franz]
  overview.call
  [4, 5, 6].each { |quantity| form['anton', :anton, [quantity, 1]]; overview.call }
  form['susi', :family, [4, 3], [4, 4]]
  overview.call
ensure
  Order.where(note: 'tutorial').destroy_all
end

## Settings

shot('admin-settings-links-menue', user: 'susi') { |n| visit(''); js("document.querySelector('.navbar a[href*=\"/links/\"]').closest('.dropdown').classList.add('open')"); shoot n, pad: 0, max_height: 340 }
shot('admin-settings-links-example') { |n| visit('admin/links'); open_main_menu('admin/links'); shoot n, pad: 0, max_height: 560 }

def link_id
  t = BankTransaction.order(:id).last
  t.update!(financial_link: FinancialLink.create!) unless t.financial_link
  t.financial_link_id
end
# rubocop:enable Style/Semicolon
