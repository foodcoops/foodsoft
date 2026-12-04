require_relative 'lib/foodsoft_services/version'

Gem::Specification.new do |spec|
  spec.name        = 'foodsoft_services'
  spec.version     = FoodsoftServices::VERSION
  spec.authors     = ['Martin Ortbauer']
  spec.email       = ['martin@villagefarmer.net']
  spec.homepage    = 'https://github.com/foodcoopsat/foodsoft'
  spec.summary     = 'Enabling a python layer on top of foodsoft'
  spec.description = 'A plugin adding navigation for a modern python vue layer on top of rails for an organication app'
  spec.required_ruby_version = '>= 3.4.0'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://github.com/foodcoopsat/foodsoft'
  spec.metadata['changelog_uri'] = 'https://github.com/foodcoopsat/foodsoft/plugins/services/Changelog.md'

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir['{app,config,db,lib}/**/*', 'MIT-LICENSE', 'Rakefile', 'README.md']
  end

  spec.add_dependency 'rails', '>= 7.0.8'
  spec.add_dependency 'deface', '~> 1.0'
  spec.metadata['rubygems_mfa_required'] = 'true'
end
