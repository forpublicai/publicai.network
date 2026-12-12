# frozen_string_literal: true

# Regression tests for the built site. Run with `bundle exec rake spec`,
# which builds _site/ first.

require "minitest/autorun"
require "nokogiri"
require "uri"
require "yaml"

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

  # Client-side redirect stubs (e.g. /contributors/ -> /contributing/).
  def redirect?(doc)
    doc.css("script").any? { |s| s.text.include?("location.replace") } ||
      doc.at_css('meta[http-equiv="refresh"]')
  end

  def noindex?(doc)
    doc.css('meta[name="robots"]').any? { |m| m["content"].to_s.include?("noindex") }
  end

  # Content pages: not a redirect stub, not marked noindex, not the 404 page.
  def indexable_pages
    html_pages.reject { |path| path == "404.html" }.select do |path|
      doc = page(path)
      !redirect?(doc) && !noindex?(doc)
    end
  end

  # Maps a URL path on publicai.network to the built file that serves it,
  # the way GitHub Pages does (/x -> x, x.html or x/index.html).
  def built_file_for(url_path)
    rel = URI.decode_www_form_component(url_path.sub(%r{\A/}, ""))
    [rel, "#{rel}.html", File.join(rel, "index.html")].find do |candidate|
      File.file?(File.join(SITE, candidate))
    end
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

  # Some SAIL pages hide the layout's .post-title and supply their own <h1>.
  HIDDEN_POST_TITLE = /\.post-title\s*(?:,[^{]*)?\{[^}]*display:\s*none/m

  def test_every_page_has_one_visible_h1
    indexable_pages.each do |path|
      doc = page(path)
      h1s = doc.css("h1")
      if doc.css("style").any? { |s| s.text.match?(HIDDEN_POST_TITLE) }
        h1s = h1s.reject { |h| h["class"].to_s.split.include?("post-title") }
      end
      assert_equal 1, h1s.size,
                   "#{path} should have exactly one visible <h1>, found: #{h1s.map { |h| h.text.strip[0, 40] }}"
    end
  end

  def test_data_tables_have_header_cells
    html_pages.each do |path|
      page(path).css(".page-content table").each do |table|
        next if table.css("td").empty?

        # Either a header row or a header cell in every row (row headers).
        rows = table.css("tr")
        headed = rows.first.at_css("th") || rows.all? { |tr| tr.at_css("th") }
        assert headed, "#{path}: table starting #{table.text.strip[0, 40].inspect} has no header cells"
      end
    end
  end

  def test_content_images_reserve_their_space
    html_pages.each do |path|
      page(path).css(".page-content img[src^='/'], .page-content img:not([src*=':'])").each do |img|
        next if img["src"].to_s.end_with?(".ico", ".svg")

        assert img["width"] && img["height"],
               "#{path}: <img src=#{img['src']}> needs width and height attributes to avoid layout shift"
      end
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

class PerformanceTest < Minitest::Test
  include SiteHelpers

  IMAGE_BUDGET = 500 * 1024

  def test_images_on_pages_stay_within_budget
    html_pages.each do |path|
      page(path).css("img[src]").each do |img|
        src = img["src"]
        next if src.match?(%r{\A(?:[a-z]+:)?//}i) && !src.match?(%r{\Ahttps?://publicai\.network/}i)

        url_path = URI(src.sub(%r{\Ahttps?://publicai\.network}i, "")).path
        url_path = File.join(File.dirname("/#{path}"), url_path) unless url_path.start_with?("/")
        file = built_file_for(File.expand_path(url_path, "/"))
        next unless file

        size = File.size(File.join(SITE, file))
        assert size <= IMAGE_BUDGET,
               "#{path}: #{src} is #{size / 1024} KB; resize or compress it below #{IMAGE_BUDGET / 1024} KB"
      end
    end
  end
end

class SeoTest < Minitest::Test
  include SiteHelpers

  SITE_URL = "https://publicai.network"

  def config
    @config ||= YAML.safe_load_file(File.expand_path("../_config.yml", __dir__))
  end

  def test_sitemap_robots_and_404_are_published
    %w[sitemap.xml robots.txt 404.html].each do |f|
      assert File.exist?(File.join(SITE, f)), "#{f} was not built"
    end
    assert_includes File.read(File.join(SITE, "robots.txt")), "#{SITE_URL}/sitemap.xml"
  end

  def test_sitemap_lists_only_live_indexable_pages
    locs = Nokogiri::XML(File.read(File.join(SITE, "sitemap.xml"))).remove_namespaces!.css("loc").map(&:text)
    refute_empty locs
    locs.each do |loc|
      assert loc.start_with?("#{SITE_URL}/"), "sitemap entry #{loc} is not on #{SITE_URL}"
      file = built_file_for(URI(loc).path)
      assert file, "sitemap lists #{loc}, which was not built"
      next unless file.end_with?(".html")

      doc = page(file)
      refute redirect?(doc), "sitemap lists the redirect stub #{loc}"
      refute noindex?(doc), "sitemap lists the noindex page #{loc}"
    end
  end

  def test_absolute_links_to_this_site_resolve
    html_pages.each do |path|
      page(path).css("a[href]").each do |a|
        href = a["href"]
        next unless href.match?(%r{\Ahttps?://(www\.)?publicai\.network(/|\z)}i)

        url_path = URI(href).path
        next if url_path.empty? || url_path == "/"

        assert built_file_for(url_path), "#{path} links to #{href}, which is not in the built site"
      end
    end
  end

  def test_pages_have_their_own_description
    default = config["description"]
    seen = {}
    indexable_pages.each do |path|
      desc = page(path).at_css('meta[name="description"]')&.[]("content").to_s.strip
      refute_empty desc, "#{path} has no meta description"
      if path != "index.html"
        refute_equal default, desc,
                     "#{path} reuses the site-wide description; add a `description:` to its front matter"
      end
      assert_nil seen[desc], "#{path} has the same description as #{seen[desc]}"
      seen[desc] = path
    end
  end
end
