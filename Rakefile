# frozen_string_literal: true

# Site checks. Run `bundle exec rake test` (CI runs the same thing).
#
#   rake build  - production build into _site/
#   rake proof  - html-proofer over _site/ (internal links, images, scripts)
#   rake spec   - regression tests in test/ against _site/
#   rake test   - all of the above

require "rake/testtask"

SITE_DIR = "_site"

desc "Build the site the way GitHub Pages does (JEKYLL_ENV=production)"
task :build do
  sh({ "JEKYLL_ENV" => "production" }, "bundle exec jekyll build --quiet --destination #{SITE_DIR}")
end

desc "Check the built site's internal links, images and scripts"
task proof: :build do
  require "html-proofer"

  HTMLProofer.check_directory(
    SITE_DIR,
    checks: %w[Links Images Scripts],
    # External sites rate-limit and go down; checking them would make CI flaky.
    disable_external: true,
    # A few partner sites still only serve plain http.
    enforce_https: false,
    allow_hash_href: true
  ).run
end

Rake::TestTask.new(spec: :build) do |t|
  t.libs << "test"
  t.test_files = FileList["test/**/*_test.rb"]
  t.warning = false
end

desc "Build the site, then run html-proofer and the regression tests"
task test: %i[proof spec]

task default: :test
