# Gives every link to another site rel="nofollow noopener" and target="_blank", so pages and
# Markdown don't have to spell it out. Links to my own accounts (the urls in _data/accounts.yml)
# also get rel="me". Any other rel values already on a link are kept.
require "cgi"
require "uri"

module ExternalLinks
  ANCHOR_TAG = /<a\s[^>]*>/i
  HREF = /\bhref\s*=\s*(["'])(https?:\/\/[^"']+)\1/i
  REL = /\brel\s*=\s*(["'])(.*?)\1/i
  TARGET = /\btarget\s*=/i

  def self.process(html, site)
    own_host = URI(site.config["url"].to_s).host
    my_urls = (site.data["accounts"] || {}).values.map { |account| account["url"] }

    html.gsub(ANCHOR_TAG) do |tag|
      href = tag[HREF, 2]
      next tag unless href

      url = CGI.unescapeHTML(href)
      host = URI(url).host rescue nil
      next tag if host.nil? || host == own_host

      wanted = (my_urls.include?(url) ? %w[me] : []) + %w[nofollow noopener]
      existing = tag[REL, 2].to_s.split
      rel = %(rel="#{(wanted + (existing - wanted)).join(" ")}")

      tag = tag =~ REL ? tag.sub(REL, rel) : tag.sub(/\A<a/i, "<a #{rel}")
      tag = tag.sub(/\A<a/i, '<a target="_blank"') unless tag =~ TARGET
      tag
    end
  end
end

Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  item.output = ExternalLinks.process(item.output, item.site) if item.output_ext == ".html"
end
