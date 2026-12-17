# frozen_string_literal: true

source "https://rubygems.org"
gemspec

gem "jekyll", ENV["JEKYLL_VERSION"] if ENV["JEKYLL_VERSION"]
gem "kramdown-parser-gfm" if ENV["JEKYLL_VERSION"] == "~> 3.9"

# Site plugins (all on the GitHub Pages allow-list).
gem "jekyll-sitemap", "~> 1.4"

# Site checks run by `bundle exec rake test` and CI. Not part of the theme.
group :test do
  gem "html-proofer", "~> 5.0"
  gem "minitest", "~> 5.25"
  gem "rake", "~> 13.0"
end
