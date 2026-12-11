# Turns off parts of the minima theme this site doesn't use. Neither can be done in _config.yml:
# Jekyll loads a theme's gem dependencies on its own, and `exclude` doesn't apply to theme files.

# jekyll-feed comes in as a minima dependency, but this site has no posts or feed.
# Drop its generator so no feed.xml is built.
Jekyll::Hooks.register :site, :after_init do |site|
  site.generators.reject! { |generator| generator.class.name == "JekyllFeed::Generator" }
end

# minima copies its own assets into the site. Drop the ones this site doesn't use (the footer
# social icons were removed).
UNUSED_THEME_ASSETS = ["/assets/minima-social-icons.svg"].freeze

Jekyll::Hooks.register :site, :post_read do |site|
  site.static_files.reject! { |file| UNUSED_THEME_ASSETS.include?(file.relative_path) }
end
