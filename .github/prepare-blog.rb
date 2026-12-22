# Stage Markdown in the disposable Pages checkout. Only originals enter site.posts.
require "date"
require "fileutils"
require "open3"
require "yaml"

def dated_path(path)
  name = File.basename(path)
  return path if name.match?(/\A\d{4}-\d{2}-\d{2}-/)

  # Follow renames, but a copy of a template starts a new post.
  date, status = Open3.capture2("git", "--literal-pathspecs", "log", "-1",
                               "--follow", "--diff-filter=AC", "--format=%as", "--", path)
  abort "Missing Git history for #{path}" unless status.success? && !date.empty?
  dated = File.join(File.dirname(path), "#{date.strip}-#{name}")
  abort "Duplicate post filename: #{dated}" if File.exist?(dated)
  FileUtils.cp(path, dated)
  dated
end

def markdown(path)
  text = File.read(path, encoding: "bom|utf-8")
  header = text.match(/\A---[ \t]*\r?\n(.*?)^---[ \t]*\r?$(?:\n|\z)/m)
  return [{}, text] unless header

  data = YAML.safe_load(header[1], permitted_classes: [Date, Time]) || {}
  [data, header.post_match]
end

Dir.glob("_posts/**/*blog.md").each do |original|
  next unless File.file?(original)
  dated = dated_path(original)
  english = original.delete_suffix(".md") + "-en.md"
  next unless File.file?(english)

  source, = markdown(original)
  next if source["published"] == false

  translation, body = markdown(english)
  next if translation["published"] == false || body.strip.empty?

  # Match by path, including the original's date even if English was added later.
  target = dated.sub(%r{\A_posts/}, "_translations/")
  FileUtils.mkdir_p(File.dirname(target))
  metadata = translation.except("date", "slug", "permalink", "lang", "layout")
  metadata.merge!(source.slice("date", "slug"))
  # The article footer reads the translated document's own categories.
  unless metadata.key?("categories") || metadata.key?("category")
    metadata.merge!(source.slice("categories", "category"))
  end
  header = metadata.empty? ? "---\n" : YAML.dump(metadata)
  File.write(target, header + "---\n" + body)
end
