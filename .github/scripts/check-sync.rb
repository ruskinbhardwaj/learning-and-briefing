# Checks that files holding the same information in more than one place agree.
# Run by the build workflow; any mismatch fails the build, so a pull request that
# updates one copy without the other can't be merged. The linked files are listed
# in principles/README.md under "Linked files".
require "yaml"
Encoding.default_external = Encoding::UTF_8
require "date"

errors = []
def ids(path) = YAML.safe_load(File.read(path)).map { |t| t["id"] }

# 1. Topics: the site's list, the principles, the topic pages and the Landscape.
topics = ids("site/_data/topics.yml")
topics_md = File.read("principles/topics.md").scan(/^## .*\(`([a-z0-9-]+)`\)/).flatten
pages = Dir["site/pages/topics/*.md"].map { |f| File.basename(f, ".md") } - ["index"]
landscape = File.read("site/pages/landscape.md").scan(%r{'/topics/([a-z0-9-]+)/'}).flatten.uniq
{ "principles/topics.md" => topics_md, "site/pages/topics/" => pages, "site/pages/landscape.md" => landscape }.each do |where, found|
  (topics - found).each { |t| errors << "Topic '#{t}' is in site/_data/topics.yml but missing from #{where}" }
  (found - topics).each { |t| errors << "Topic '#{t}' is in #{where} but missing from site/_data/topics.yml" }
end

# 2. Article types: the site's list, the principles' table, review windows and type pages.
types = YAML.safe_load(File.read("site/_data/types.yml"))
type_ids = types.map { |t| t["id"] }
structure = File.read("principles/structure.md").scan(/^\| [^|]+\| `([a-z-]+)` \|/).flatten
review = YAML.safe_load(File.read("_config.yml"))["review_days"].keys
{ "principles/structure.md" => structure, "_config.yml review_days" => review }.each do |where, found|
  (type_ids - found).each { |t| errors << "Type '#{t}' is in site/_data/types.yml but missing from #{where}" }
  (found - type_ids).each { |t| errors << "Type '#{t}' is in #{where} but missing from site/_data/types.yml" }
end
types.each do |t|
  page = Dir["site/pages/*.md"].find { |f| File.read(f).include?("permalink: #{t["page"]}") }
  errors << "Type '#{t["id"]}' has no page with permalink #{t["page"]}" unless page
end

# 3. Every article uses known topics and types.
Dir["_posts/*.md"].each do |f|
  fm = YAML.safe_load(File.read(f).split(/^---\s*$/)[1], permitted_classes: [Date])
  (Array(fm["topics"]) - topics).each { |t| errors << "#{f} uses unknown topic '#{t}'" }
  errors << "#{f} uses unknown type '#{fm["type"]}'" unless type_ids.include?(fm["type"])
end

if errors.empty?
  puts "Linked files agree."
else
  puts errors.map { |e| "::error::#{e}" }
  exit 1
end
