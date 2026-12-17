# frozen_string_literal: true

# Regression tests for the built site. Run with `bundle exec rake spec`,
# which builds _site/ first.

require "minitest/autorun"
require "nokogiri"

SITE = File.expand_path("../_site", __dir__)

module SiteHelpers
  def page(path)
    file = File.join(SITE, path)
    assert File.exist?(file), "#{path} was not built"
    Nokogiri::HTML5(File.read(file, encoding: "UTF-8"))
  end

  def html_pages
    Dir.glob(File.join(SITE, "**", "*.html")).map { |f| f.delete_prefix("#{SITE}/") }
  end

  def stylesheet
    File.read(File.join(SITE, "assets/css/style.css"))
  end
end

class ThirdPartyTest < Minitest::Test
  include SiteHelpers

  def test_google_analytics_loads_once_per_page
    html_pages.each do |path|
      tags = page(path).css('script[src*="googletagmanager.com/gtag/js"]')
      next if tags.empty? # pages with their own layout may opt out

      assert_equal 1, tags.size, "#{path} loads gtag.js #{tags.size} times"
    end
    assert_equal 1, page("index.html").css('script[src*="googletagmanager.com/gtag/js"]').size
  end

  def test_external_stylesheets_and_scripts_are_pinned
    html_pages.each do |path|
      doc = page(path)
      doc.css('link[rel="stylesheet"][href^="http"], script[src^="http"]').each do |el|
        url = el["href"] || el["src"]
        refute_match(/@latest\b/, url, "#{path} loads an unpinned asset: #{url}")
        next unless url.include?("cdn.jsdelivr.net")

        assert el["integrity"], "#{path} loads #{url} without an integrity hash"
      end
    end
  end

  def test_internal_files_are_not_published
    %w[scripts/update_repos.py minima.gemspec google-analytics.html Gemfile Gemfile.lock].each do |f|
      refute File.exist?(File.join(SITE, f)), "#{f} should not be published"
    end
  end
end

class AccessibilityTest < Minitest::Test
  include SiteHelpers

  def test_every_page_has_one_h1
    %w[index.html seminar.html libraries.html publications/index.html].each do |path|
      assert_equal 1, page(path).css("h1").size, "#{path} should have exactly one <h1>"
    end
  end

  def test_mobile_menu_toggle_is_named_and_controls_the_nav
    doc = page("index.html")
    trigger = doc.at_css("#nav-trigger")
    refute_nil trigger
    refute_empty trigger["aria-label"].to_s, "menu checkbox needs an accessible name"
    nav = doc.at_css("##{trigger['aria-controls']}")
    refute_nil nav, "aria-controls must point at the nav"
    assert_equal "nav", nav.name
    doc.css("label[aria-label]").each do |label|
      flunk "aria-label is not allowed on <label>: #{label.to_html[0, 80]}"
    end
  end

  def test_mobile_menu_checkbox_stays_focusable
    css = stylesheet
    # The small-screen block must turn the checkbox back on, or keyboard
    # users cannot open the menu.
    small = css[/@media screen and \(max-width: 980px\)\s*\{(.*)/m, 1]
    refute_nil small
    assert_match(/\.nav-trigger\s*\{[^}]*display:\s*block/, small)
    assert_match(/\.nav-trigger:focus-visible\s*~\s*\.nav-toggle/, small)
  end

  def test_images_have_alt_text
    html_pages.each do |path|
      page(path).css("img:not([alt])").each do |img|
        flunk "#{path}: <img src=#{img['src']}> has no alt attribute"
      end
    end
  end

  def test_form_controls_have_names
    html_pages.each do |path|
      doc = page(path)
      doc.css("select, textarea, input:not([type=hidden])").each do |el|
        named = el["aria-label"] || el["aria-labelledby"] || el["title"] ||
                (el["id"] && doc.at_css("label[for='#{el['id']}']")) ||
                el.ancestors("label").any?
        assert named, "#{path}: <#{el.name} id=#{el['id']}> has no accessible name"
      end
    end
  end

  # Text colours that measured below WCAG AA (4.5:1) on this site's
  # backgrounds and were replaced. Borders and fills may still use them.
  LOW_CONTRAST_TEXT = {
    "#667eea" => "#4f5fc9", "#007bff" => "#0062cc", "#6c757d" => "#5c636a",
    "#b8860b" => "#8a6508", "#dc3545" => "#b02a37", "#808080" => "#6b6b6b"
  }.freeze

  def test_low_contrast_text_colours_stay_gone
    html_pages.each do |path|
      html = File.read(File.join(SITE, path), encoding: "UTF-8")
      LOW_CONTRAST_TEXT.each do |bad, good|
        refute html.match?(/(?<![-\w])color:\s*#{bad}\b/i),
               "#{path} uses #{bad} as a text colour; use #{good}"
      end
    end
  end

  def test_no_empty_links
    html_pages.each do |path|
      page(path).css("a[href='']").each do |a|
        flunk "#{path}: link #{a.text.strip.inspect} has an empty href"
      end
    end
  end
end
