# Makes the drawings of the docs with the texts of one language. Needs no Foodsoft data.
# See README.md. Usage: rails runner drawings.rb <language> <output folder>
require 'ferrum'
require 'fileutils'
require 'yaml'

LANG_CODE, OUT = ARGV
abort 'Usage: rails runner drawings.rb <language> <output folder>' unless OUT
T = YAML.load_file(File.join(__dir__, "texts.#{LANG_CODE}.yml"), symbolize_names: true)
D = T[:drawings] or abort "No texts for the drawings in texts.#{LANG_CODE}.yml"
FileUtils.mkdir_p(OUT)

BLUE = '#729fcf'.freeze
GREEN = '#81d41a'.freeze
PALE = '#dee6f0'.freeze
LINE = 'stroke="#3465a4" stroke-width="1.2"'.freeze

# The area is always [x, y, width, height]
def text(area, content, size: 28, align: 'center', color: '#000')
  x, y, w, h = area
  style = "width:#{w}px;height:#{h}px;display:flex;align-items:center;justify-content:#{align};text-align:#{align};font:#{size}px/1.15 'Liberation Sans',sans-serif;color:#{color};hyphens:manual"
  %(<foreignObject x="#{x}" y="#{y}" width="#{w}" height="#{h}"><div xmlns="http://www.w3.org/1999/xhtml" style="#{style}"><span>#{content}</span></div></foreignObject>)
end

def box(area, content, fill: BLUE, **)
  x, y, w, h = area
  %(<rect x="#{x}" y="#{y}" width="#{w}" height="#{h}" rx="12" fill="#{fill}" #{LINE}/>) + text(area, content, **)
end

def line(*points, arrow: true)
  %(<polyline points="#{points.map { |p| p.join(',') }.join(' ')}" fill="none" #{LINE} #{'marker-end="url(#arrow)"' if arrow}/>)
end

# A box whose tip starts between two points of its edge and ends at the third
def callout(area, content, corners, **)
  x, y, w, h = area
  from, to, tip = corners
  points = [from, tip, to].map { |p| p.join(',') }.join(' ')
  %(<rect x="#{x}" y="#{y}" width="#{w}" height="#{h}" rx="14" fill="#{PALE}" #{LINE}/><polygon points="#{points}" fill="#{PALE}" #{LINE}/>) +
    %(<line x1="#{from[0]}" y1="#{from[1]}" x2="#{to[0]}" y2="#{to[1]}" stroke="#{PALE}" stroke-width="3"/>) + text(area, content, **)
end

names = T[:users].transform_values(&:first)
groups = T[:groups]
DRAWINGS = {
  'usage-profile-ordergroup-bestellgruppen' => [750, 290, [
    %(<rect x="6" y="8" width="738" height="274" rx="50" fill="#{PALE}" #{LINE}/>),
    text([274, 22, 200, 40], 'Foodcoop', color: '#2a6099'),
    text([74, 48, 300, 36], D[:ordergroups], align: 'left'), text([74, 228, 300, 36], D[:users], align: 'left'),
    line([130, 145], [130, 168], arrow: false),
    *[[285, 335], [375, 335], [488, 567], [573, 567], [670, 567]].map { |x, from| line([from, 145], [x, 168], arrow: false) },
    box([74, 88, 125, 57], groups[:franz]), box([256, 88, 158, 57], groups[:family]), box([478, 88, 178, 57], groups[:flat]),
    *{ franz: [74, 125], susi: [244, 80], fritz: [334, 80], heli: [448, 80], anna: [539, 80], sevi: [630, 80] }.map { |k, (x, w)| box([x, 168, w, 56], names[k], fill: GREEN) }
  ]],
  'admin-orders-bestellung' => [840, 322, [
    %(<polygon points="27,152 752,152 752,138 798,167 752,196 752,181 27,181" fill="#{PALE}" #{LINE}/>),
    line([298, 127], [332, 71]), line([470, 70], [502, 125]),
    callout([63, 27, 194, 78], D[:order_list], [[256, 72], [250, 93], [314, 94]]), callout([525, 48, 138, 56], D[:delivery], [[526, 78], [526, 96], [494, 105]]),
    box([322, 13, 147, 57], D[:supplier], fill: GREEN, size: 25), box([72, 127, 227, 79], D[:order_open]), box([491, 127, 227, 79], D[:adjustment]),
    callout([197, 229, 193, 79], D[:order_closed], [[312, 230], [358, 230], [299, 175]]), callout([617, 229, 193, 79], D[:order_settled], [[734, 230], [778, 230], [719, 175]])
  ]],
  'admin-orders-lagerbestellung3' => [710, 270, [
    line([546, 46], [444, 46]), line([546, 160], [444, 58]), line([546, 161], [194, 161]), line([276, 68], [194, 140]),
    callout([16, 24, 220, 54], D[:stock_order], [[146, 77], [200, 77], [234, 101]], size: 24),
    callout([173, 203, 176, 52], D[:order], [[276, 204], [322, 204], [271, 161]]), callout([370, 203, 224, 52], D[:restocking_order], [[405, 204], [462, 204], [474, 90]], size: 24),
    box([276, 16, 167, 73], D[:stock]), box([27, 120, 167, 72], D[:members]), box([547, 16, 146, 73], D[:supplier], fill: GREEN, size: 24), box([547, 120, 146, 72], D[:supplier], fill: GREEN, size: 24)
  ]],
  'admin-finances-invoices-rechnung-bestellung-lieferung' => [685, 250, [
    line([522, 151], [420, 48]), line([522, 151], [170, 151]), line([252, 58], [170, 130]),
    callout([461, 16, 218, 52], D[:delivery], [[496, 67], [550, 67], [477, 99]]), callout([357, 192, 176, 52], D[:order], [[460, 193], [506, 193], [455, 151]]),
    box([252, 6, 167, 73], D[:stock]), box([3, 110, 167, 72], D[:members]), box([523, 110, 146, 72], D[:supplier], fill: GREEN, size: 24)
  ]]
}.freeze

browser = Ferrum::Browser.new(headless: true, process_timeout: 40, timeout: 30, browser_options: { 'no-sandbox' => nil })
page = browser.create_page
DRAWINGS.each do |name, (width, height, parts)|
  file = File.join(OUT, "#{name}.png")
  page.command('Emulation.setDeviceMetricsOverride', width: width, height: height, deviceScaleFactor: 1.5, mobile: false)
  page.main_frame.content = <<~HTML
    <body style="margin:0;background:#fff"><svg xmlns="http://www.w3.org/2000/svg" width="#{width}" height="#{height}" style="display:block">
    <defs><marker id="arrow" markerWidth="13" markerHeight="10" refX="12" refY="5" orient="auto"><path d="M0,0 L13,5 L0,10 z" fill="#3465a4"/></marker></defs>
    #{parts.join}</svg></body>
  HTML
  page.screenshot(path: file)
  system('magick', file, '-strip', '-colors', '64', "PNG8:#{file}", exception: true)
end
browser.quit
puts "#{DRAWINGS.size} drawings made"
