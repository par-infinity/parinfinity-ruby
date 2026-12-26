require_relative "lib/parinfinity/version"

Gem::Specification.new do |s|
  s.name        = "parinfinity"
  s.version     = ParInfinity::VERSION
  s.authors     = ["PAR Infinity"]
  s.homepage    = "https://par-infinity.com/developers/sdks/"
  s.metadata    = {
    "documentation_uri" => "https://par-infinity.com/developers/api/",
    "source_code_uri"   => "https://github.com/par-infinity/parinfinity-ruby"
  }
  s.summary     = "Ruby SDK for the PAR Infinity CPaaS API"
  s.license     = "MIT"
  s.required_ruby_version = ">= 2.7"

  s.add_runtime_dependency "faraday", ">= 2.0", "< 3.0"
  s.add_runtime_dependency "faraday-multipart", "~> 1.0"
  s.add_runtime_dependency "marcel", "~> 1.0"

  s.files         = Dir["lib/**/*.rb", "docs/**/*.md", "README.md", "LICENSE"]
  s.require_paths = ["lib"]
end
