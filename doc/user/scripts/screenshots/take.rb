# Takes the screenshots of the docs from a Foodsoft with the data from sample_data.rb.
# See README.md. Usage: rails runner take.rb <language> <output folder> [part of a name ...]
require 'ferrum'
require 'fileutils'
require 'yaml'

LANG_CODE, OUT, *ONLY = ARGV
abort 'Usage: rails runner take.rb <language> <output folder> [part of a name ...]' unless OUT
T = YAML.load_file(File.join(__dir__, "texts.#{LANG_CODE}.yml"), symbolize_names: true)
I18n.locale = LANG_CODE
SCOPE = FoodsoftConfig[:default_scope]
BASE = ENV.fetch('FOODSOFT_URL', "http://localhost:3000/#{SCOPE}")
PUBLIC_URL = 'https://foodsoft.example.org/beispiel'.freeze # shown instead of BASE
SCALE = 1.5
FileUtils.mkdir_p(OUT)

class Shooter
  HELPERS = <<~JS.freeze
    window.shotRects = sel => [...document.querySelectorAll(sel)].map(e => e.getBoundingClientRect()).filter(r => r.width && r.height);
    window.shotMark = (sel, pad) => window.shotRects(sel).slice(0, 1).forEach(r => {
      const d = document.createElement('div');
      d.style.cssText = `position:absolute;z-index:99999;border:3px solid #e00000;border-radius:8px;pointer-events:none;box-sizing:border-box;` +
        `left:${r.left + scrollX - pad}px;top:${r.top + scrollY - pad}px;width:${r.width + 2 * pad}px;height:${r.height + 2 * pad}px`;
      document.body.appendChild(d);
    });
  JS

  attr_reader :page

  def initialize
    @browser = Ferrum::Browser.new(headless: true, process_timeout: 40, timeout: 30, browser_options: { 'no-sandbox' => nil, 'lang' => LANG_CODE, 'force-device-scale-factor' => SCALE })
    @pages = {}
  end

  # Runs the block in a session of this user
  def as(nick)
    @page = @pages[nick] ||= @browser.contexts.create.create_page.tap do |p|
      p.go_to("#{BASE}/login")
      p.at_css('#nick').focus.type("#{nick}@foodcoop.example")
      p.at_css('#password').focus.type('secret', :enter)
      40.times { p.at_css('#nick') ? sleep(0.25) : break }
    end
  end

  def visit(path, width: 1000, height: 900)
    page.command('Emulation.setDeviceMetricsOverride', width: width, height: height, deviceScaleFactor: SCALE, mobile: width < 500)
    page.go_to("#{BASE}/#{path}")
    settle
  end

  def settle
    page.network.wait_for_idle(timeout: 10)
    sleep 0.4
  end

  def js(code) = page.evaluate(code)

  def click(selector)
    node = page.at_css(selector) or raise "not found: #{selector}"
    node.scroll_into_view
    js("document.querySelector(#{selector.to_json}).click()")
    settle
    sleep 0.6 # animations
  end

  def fill(selector, value)
    js("(() => { const e = document.querySelector(#{selector.to_json}); e.value = #{value.to_json}; ['input','change','keyup'].forEach(t => e.dispatchEvent(new Event(t, {bubbles: true}))); if (window.$) $(e).trigger('change'); })()")
    sleep 0.3
  end

  def open_menu(selector) = js("document.querySelector(#{selector.to_json}).classList.add('open')")

  # clip: selectors, the picture shows the smallest area with all of them. to: cuts off below this many pixels.
  def shoot(name, clip: 'body', mark: nil, pad: 10, mark_pad: 4, max_height: nil, max_width: nil)
    js(HELPERS)
    js("document.activeElement && document.activeElement.blur()")
    js("document.querySelectorAll('footer, .alert-success').forEach(e => e.style.display = 'none')")
    js(<<~JS)
      (() => {
        const swap = t => t.replaceAll(#{BASE.to_json}, #{PUBLIC_URL.to_json});
        const walk = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
        while (walk.nextNode()) if (walk.currentNode.data.includes('localhost')) walk.currentNode.data = swap(walk.currentNode.data);
        document.querySelectorAll('input').forEach(i => { if (i.value.includes('localhost')) i.value = swap(i.value); });
      })()
    JS
    Array(mark).each { |m| js("shotMark(#{m.to_json}, #{mark_pad})") }
    box = js("(() => { const r = shotRects(#{clip.to_json}); if (!r.length) return null; const f = (a, k) => Math[a](...r.map(x => x[k])); return [f('min','left') + scrollX, f('min','top') + scrollY, f('max','right') + scrollX, f('max','bottom') + scrollY, document.documentElement.scrollWidth]; })()")
    raise "nothing to show: #{clip}" unless box

    x = [box[0] - pad, 0].max
    y = [box[1] - pad, 0].max
    w = [box[2] + pad, box[4]].min - x
    h = box[3] + pad - y
    w = [w, max_width].min if max_width
    h = [h, max_height].min if max_height
    data = page.command('Page.captureScreenshot', format: 'png', captureBeyondViewport: true, clip: { x: x, y: y, width: w, height: h, scale: 1 })['data']
    save(name, Base64.decode64(data))
  end

  def save(name, png)
    file = File.join(OUT, "#{name}.png")
    File.binwrite(file, png)
    system('magick', file, '-strip', '-colors', '128', "PNG8:#{file}", exception: true)
  end

  # One page of a PDF without its footer, cut to what is printed on it
  def pdf(name, content, page: 1)
    Tempfile.create(['shot', '.pdf']) do |f|
      f.binmode
      f.write(content)
      f.close
      system('pdftoppm', '-r', '110', '-f', page.to_s, '-l', page.to_s, '-png', '-singlefile', f.path, f.path, exception: true)
      system('magick', "#{f.path}.png", '-gravity', 'south', '-chop', '0x90', '-trim', '+repage', '-bordercolor', 'white', '-border', '15', '-colors', '64', "PNG8:#{File.join(OUT, name)}.png", exception: true)
      File.delete("#{f.path}.png")
    end
  end

  def quit = @browser.quit
end

SHOTS = {}
def shot(name, user: 'anton', &block) = SHOTS[name] = [user, block]

require_relative 'shots'

selected = SHOTS.select { |name, _| ONLY.empty? || ONLY.any? { |o| name.include?(o) } }
shooter = Shooter.new
failed = selected.reject do |name, (user, block)|
  shooter.as(user)
  shooter.instance_exec(name, &block)
  true
rescue StandardError => e
  warn "FAILED #{name}: #{e.class}: #{e.message[0, 200]}"
  false
end
shooter.quit
puts "#{selected.size - failed.size} of #{selected.size} screenshots taken"
exit 1 if failed.any?
