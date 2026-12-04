require 'foodsoft_services/version'
require 'foodsoft_services/engine'

module FoodsoftServices
  def self.enabled?
    FoodsoftConfig[:use_services]
  end
end
