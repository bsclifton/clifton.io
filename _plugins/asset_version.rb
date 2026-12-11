# Liquid filter that adds a content-based version to an asset URL, so browsers fetch a file again
# whenever it changes (and keep using their cached copy while it doesn't):
#
#   {{ "/assets/main.css" | versioned | relative_url }}  ->  /assets/main.css?v=3f9a1c2e
#
# The version is the start of the file's MD5. For the stylesheet, which Jekyll builds from
# assets/main.scss plus the minima theme, it hashes main.scss together with Gemfile.lock, so a
# theme or Sass update also changes it. Paths that don't match a file are left unchanged.
require "digest"

module AssetVersion
  @digests = {}

  class << self
    def digest(files)
      key = files.map { |f| [f, File.mtime(f).to_f] }
      @digests[key] ||= Digest::MD5.hexdigest(files.map { |f| File.binread(f) }.join)[0, 8]
    end
  end

  def versioned(path)
    path = path.to_s
    site = @context.registers[:site]
    file = File.join(site.source, path.sub(%r{\A/}, "").sub(/[?#].*\z/, ""))

    files =
      if File.file?(file)
        [file]
      elsif file.end_with?(".css") && File.file?(file.sub(/\.css\z/, ".scss"))
        [file.sub(/\.css\z/, ".scss"), File.join(site.source, "Gemfile.lock")].select { |f| File.file?(f) }
      end
    return path unless files

    "#{path}#{path.include?("?") ? "&" : "?"}v=#{AssetVersion.digest(files)}"
  end
end

Liquid::Template.register_filter(AssetVersion)
