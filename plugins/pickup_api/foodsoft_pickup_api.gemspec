$:.push File.expand_path('lib', __dir__)

require 'foodsoft_pickup_api/version'

Gem::Specification.new do |s|
  s.name        = 'foodsoft_pickup_api'
  s.version     = FoodsoftPickupApi::VERSION
  s.authors     = ['Martin Ortbauer']
  s.email       = ['mortbauer@gmail.com']
  s.homepage    = 'https://github.com/foodcoopsat/foodsoft'
  s.summary     = 'Pickup API plugin for foodsoft.'
  s.description = 'JSON API used by the pickup and distribute apps.'
  s.required_ruby_version = '>= 3.4.0'

  s.files = Dir['{app,config,lib}/**/*'] + ['README.md']

  s.add_dependency 'rails'
  s.metadata['rubygems_mfa_required'] = 'true'
end
