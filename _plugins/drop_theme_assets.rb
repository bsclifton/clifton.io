# minima copies its own assets into the site, and `exclude` in _config.yml doesn't apply to
# theme files. Drop the ones this site doesn't use (the footer social icons were removed).
UNUSED_THEME_ASSETS = ["/assets/minima-social-icons.svg"].freeze

Jekyll::Hooks.register :site, :post_read do |site|
  site.static_files.reject! { |file| UNUSED_THEME_ASSETS.include?(file.relative_path) }
end
