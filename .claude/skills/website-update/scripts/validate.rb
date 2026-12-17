#!/usr/bin/env ruby
# Validates the website's content files. Run from the repo root:
#   ruby .claude/skills/website-update/scripts/validate.rb
# Exits 1 if any error is found. Warnings are printed but do not fail.

# encoding: utf-8
require "yaml"
require "date"
Encoding.default_external = Encoding::UTF_8
Encoding.default_internal = Encoding::UTF_8

ROOT = Dir.pwd
ME = "Ronast Subedi"
NEWS_TYPES = %w[paper award milestone service talk].freeze
PUB_TAGS = %w[first-author vlm data-efficient medical vision].freeze
LINK_KEYS = %w[paper pdf arxiv code scholar].freeze

$errors = []
$warnings = []
def err(where, msg)
  $errors << "#{where}: #{msg}"
end

def warn_(where, msg)
  $warnings << "#{where}: #{msg}"
end

def load_yaml(text)
  YAML.safe_load(text, permitted_classes: [Date, Time])
rescue ArgumentError
  YAML.safe_load(text, [Date, Time])
end

def front_matter(path)
  text = File.read(path)
  m = text.match(/\A---\s*\n(.*?)\n---\s*\n/m)
  return [nil, text] unless m
  [load_yaml(m[1]), m.post_match]
end

def date?(v)
  v.is_a?(Date) || v.is_a?(Time)
end

unless File.exist?(File.join(ROOT, "_config.yml")) && Dir.exist?(File.join(ROOT, "_publications"))
  abort "Run this from the website repo root (where _config.yml and _publications/ are)."
end

# ---------------------------------------------------------------- publications
pubs = {}
Dir[File.join(ROOT, "_publications", "*.md")].sort.each do |path|
  rel = path.sub("#{ROOT}/", "")
  slug = File.basename(path, ".md")
  begin
    fm, body = front_matter(path)
  rescue Psych::SyntaxError => e
    err(rel, "YAML error: #{e.message}")
    next
  end
  if fm.nil?
    err(rel, "missing front matter (--- ... ---)")
    next
  end
  pubs[slug] = fm

  %w[title authors venue venue_short year date].each do |k|
    err(rel, "missing required field '#{k}'") if fm[k].nil? || fm[k].to_s.strip.empty?
  end
  err(rel, "'date' must be YYYY-MM-DD") if fm["date"] && !date?(fm["date"])
  err(rel, "'year' must be a number") if fm["year"] && !fm["year"].is_a?(Integer)

  authors = fm["authors"]
  if authors.is_a?(Array)
    names = authors.map { |a| a.to_s.gsub(/[*†]/, "").strip }
    err(rel, "authors must include exactly '#{ME}' (spelled this way so it gets highlighted)") unless names.include?(ME)
    first_like = names.first == ME || authors.any? { |a| a.to_s.include?(ME) && a.to_s.include?("*") }
    tags = Array(fm["tags"])
    if first_like && !tags.include?("first-author")
      warn_(rel, "Ronast looks like (co-)first author but the 'first-author' tag is missing")
    elsif !first_like && tags.include?("first-author")
      warn_(rel, "'first-author' tag set but Ronast is not first or co-first (*) author")
    end
    if authors.any? { |a| a.to_s =~ /[*†]/ } && fm["author_note"].to_s.empty?
      warn_(rel, "authors use * or † but 'author_note' is missing")
    end
  elsif authors
    err(rel, "'authors' must be a list")
  end

  Array(fm["tags"]).each { |t| err(rel, "unknown tag '#{t}' (allowed: #{PUB_TAGS.join(', ')})") unless PUB_TAGS.include?(t) }

  if fm["thumbnail"]
    img = File.join(ROOT, fm["thumbnail"].to_s.sub(%r{\A/}, ""))
    err(rel, "thumbnail not found: #{fm['thumbnail']}") unless File.exist?(img)
  else
    warn_(rel, "no thumbnail: the card shows a placeholder")
  end

  links = fm["links"] || {}
  if links.is_a?(Hash)
    links.each do |k, v|
      err(rel, "unknown link key '#{k}' (allowed: #{LINK_KEYS.join(', ')})") unless LINK_KEYS.include?(k)
      err(rel, "link '#{k}' is empty") if v.to_s.strip.empty?
      err(rel, "link '#{k}' should start with http(s):// or /") unless v.to_s =~ %r{\A(https?://|/)}
    end
    warn_(rel, "no paper/pdf/arxiv link") if (links.keys & %w[paper pdf arxiv]).empty?
  else
    err(rel, "'links' must be a mapping")
  end

  warn_(rel, "no 'abstract'") if fm["abstract"].to_s.strip.empty?
  warn_(rel, "no 'bibtex'") if fm["bibtex"].to_s.strip.empty?
  warn_(rel, "no 'tldr'") if fm["tldr"].to_s.strip.empty?
  warn_(rel, "contains a TODO note") if body.include?("TODO")
  err(rel, "has 'selected' but it is not true/false") if fm.key?("selected") && ![true, false].include?(fm["selected"])
end

# ---------------------------------------------------------------- news
news_path = File.join(ROOT, "_data", "news.yml")
begin
  news = load_yaml(File.read(news_path)) || []
  err("_data/news.yml", "must be a list") unless news.is_a?(Array)
  seen = {}
  Array(news).each_with_index do |item, i|
    where = "_data/news.yml item #{i + 1}"
    unless item.is_a?(Hash)
      err(where, "each item must be a mapping with date/text")
      next
    end
    text = item["text"].to_s.strip
    where += " (#{text[0, 50]}…)"
    err(where, "missing 'date'") if item["date"].nil?
    err(where, "'date' must be YYYY-MM-DD") if item["date"] && !date?(item["date"])
    err(where, "missing 'text'") if text.empty?
    if item["type"] && !NEWS_TYPES.include?(item["type"])
      err(where, "unknown type '#{item['type']}' (allowed: #{NEWS_TYPES.join(', ')})")
    end
    err(where, "precision may only be 'year'") if item["precision"] && item["precision"] != "year"
    err(where, "do not use 'our' in news") if text =~ /\bour\b/i
    if item["type"] == "paper" && text !~ /\A(First-author paper|Paper)\b/
      err(where, "paper news must start with 'First-author paper' or 'Paper'")
    end
    text.scan(%r{\]\(/publications/([^/)]+)/?\)}).flatten.each do |s|
      err(where, "links to /publications/#{s}/ but _publications/#{s}.md does not exist") unless pubs.key?(s)
    end
    key = [item["date"].to_s, text]
    warn_(where, "duplicate news item") if seen[key]
    seen[key] = true
  end
  if Array(news).any? { |n| n.is_a?(Hash) && n["date"] && date?(n["date"]) && n["date"].to_date > Date.today + 1 }
    warn_("_data/news.yml", "an item is dated in the future")
  end
rescue Psych::SyntaxError => e
  err("_data/news.yml", "YAML error: #{e.message}")
end

# ---------------------------------------------------------------- cv
begin
  cv = load_yaml(File.read(File.join(ROOT, "_data", "cv.yml"))) || {}
  %w[education experience skills service honors].each do |k|
    err("_data/cv.yml", "missing section '#{k}'") unless cv[k].is_a?(Array)
  end
  Array(cv["education"]).each_with_index do |e, i|
    %w[title org date].each { |k| err("_data/cv.yml education #{i + 1}", "missing '#{k}'") if e[k].to_s.empty? }
  end
  Array(cv["experience"]).each_with_index do |e, i|
    %w[title org date].each { |k| err("_data/cv.yml experience #{i + 1}", "missing '#{k}'") if e[k].to_s.empty? }
  end
rescue Psych::SyntaxError => e
  err("_data/cv.yml", "YAML error: #{e.message}")
end
err("assets/pdf/CV_Ronast.pdf", "missing: every 'Download CV' link points here") unless File.exist?(File.join(ROOT, "assets/pdf/CV_Ronast.pdf"))

# ---------------------------------------------------------------- posts
Dir[File.join(ROOT, "_posts", "*")].sort.each do |path|
  rel = path.sub("#{ROOT}/", "")
  unless File.basename(path) =~ /\A\d{4}-\d{2}-\d{2}-[a-z0-9-]+\.(md|markdown|html)\z/
    err(rel, "post file name must be YYYY-MM-DD-lowercase-slug.md")
    next
  end
  begin
    fm, = front_matter(path)
  rescue Psych::SyntaxError => e
    err(rel, "YAML error: #{e.message}")
    next
  end
  if fm.nil?
    err(rel, "missing front matter")
    next
  end
  err(rel, "missing 'title'") if fm["title"].to_s.empty?
  warn_(rel, "missing 'description' (shown on the Blog list)") if fm["description"].to_s.empty?
  err(rel, "'tags' must be a list") if fm["tags"] && !fm["tags"].is_a?(Array)
end

# ---------------------------------------------------------------- report
puts "Checked #{pubs.size} publications, #{Array(news).size} news items, #{Dir[File.join(ROOT, '_posts', '*')].size} posts."
unless $warnings.empty?
  puts "\nWarnings (#{$warnings.size}):"
  $warnings.each { |w| puts "  - #{w}" }
end
if $errors.empty?
  puts "\nOK: no errors."
else
  puts "\nErrors (#{$errors.size}):"
  $errors.each { |e| puts "  - #{e}" }
  exit 1
end
