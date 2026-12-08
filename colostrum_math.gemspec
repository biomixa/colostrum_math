# frozen_string_literal: true

require_relative "lib/colostrum_math/version"

Gem::Specification.new do |spec|
  spec.name = "colostrum_math"
  spec.version = ColostrumMath::VERSION
  spec.authors = ["BIOMIXA"]
  spec.email = ["biomixastore@gmail.com"]

  spec.summary = "Label math for colostrum powder: servings per jar, run-out date, cost per serving, cost per gram of IgG."
  spec.description = "Ruby port of the colostrum-math npm package from BIOMIXA. Turns the numbers printed on a colostrum " \
                     "powder label into servings per jar, the date a jar runs out, the price of one serving, grams of " \
                     "IgG per serving and the price of a gram of IgG, and ranks several jars by that last number. Pure " \
                     "Ruby, no dependencies, with a colostrum-math command. Arithmetic only: no dosing or medical advice."
  spec.homepage = "https://biomixa.com/"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.6"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "documentation_uri" => "https://biomixa.com/blogs/news/how-much-colostrum-per-day",
    "source_code_uri" => "https://github.com/biomixa/colostrum_math",
    "bug_tracker_uri" => "https://github.com/biomixa/colostrum_math/issues",
    "changelog_uri" => "https://github.com/biomixa/colostrum_math/blob/main/CHANGELOG.md",
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir["lib/**/*.rb", "exe/*", "README.md", "CHANGELOG.md", "LICENSE.txt"]
  spec.bindir = "exe"
  spec.executables = ["colostrum-math"]
  spec.require_paths = ["lib"]
end
