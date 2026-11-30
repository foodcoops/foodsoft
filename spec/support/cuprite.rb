require 'capybara/cuprite'

Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(
    app,
    window_size: [1400, 1000],
    process_timeout: 20,   # how long to wait for Chrome to start
    timeout: 10,           # per-command timeout, so you get an error instead of a hang
    js_errors: false,      # TODO: Remove temporary fix to ignore JavaScript errors
    browser_options: {
      'no-sandbox' => nil,             # needed when running as root in a container
      'disable-dev-shm-usage' => nil,  # Docker's /dev/shm is 64 MB by default
      'disable-gpu' => nil
    }
  )
end
Capybara.javascript_driver = :cuprite
