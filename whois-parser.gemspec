# -*- encoding: utf-8 -*-
$:.push File.expand_path('../lib', __FILE__)
require 'whois/parser/version'

Gem::Specification.new do |s|
  s.name        = 'whois-parser'
  s.version     = Whois::Parser::VERSION
  s.authors     = ['Simone Carletti']
  s.email       = ['weppos@weppos.net']
  s.homepage    = 'https://whoisrb.org/'
  s.summary     = 'A pure Ruby WHOIS parser.'
  s.description = 'Whois Parser is a WHOIS parser written in pure Ruby. It can parse and convert responses into easy-to-use Ruby objects.'
  s.license     = 'MIT'

  s.required_ruby_version = ">= 2.3"

  s.require_paths    = %w( lib )
  _root              = File.dirname(__FILE__)
  s.files            = Dir.chdir(_root) { Dir.glob('{lib,data}/**/*') + Dir.glob('*.{gemspec,md,txt}') }.select { |f| File.file?(File.join(_root, f)) }
  s.test_files       = s.files.grep(%r{^(test|spec|features)/})
  s.extra_rdoc_files = %w( LICENSE.txt .yardopts ).select { |f| File.file?(File.join(_root, f)) }

  s.add_dependency "whois", ">= 4.1.0"
  s.add_dependency "activesupport", ">= 4"

  s.add_development_dependency "rake"
  s.add_development_dependency "rspec"
  s.add_development_dependency "yard"
end