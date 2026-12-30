# frozen_string_literal: true

require "nokogiri"
require "yaml"

def page(path)
  Nokogiri::HTML5(File.read(File.join("_site", path, "index.html")))
end

projects = YAML.safe_load_file("_data/projects.yml")
urls = projects.map { |project| "/projects/#{project.fetch('slug')}/" }
raise "Duplicate project URLs" unless urls == urls.uniq

{ "/" => "a.project", "/projects/" => "a.project-tile" }.each do |path, selector|
  links = page(path).css(selector).map { |link| link["href"] }
  raise "Incorrect project links on #{path}" unless urls == links
end

urls.zip(projects).each do |url, project|
  doc = page(url)
  body = doc.at_css(".readme")
  raise "Missing README on #{url}" if !body || body.text.strip.empty?
  if ENV["README_FETCHED_AT"]
    live = body.at_css(".readme-body[data-repo]")
    raise "Missing README publisher on #{url}" unless live && live["data-repo"] == project["repo"]
    raise "Missing README version on #{url}" unless live["data-sha"].match?(/\A[0-9a-f]{40}\z/)
    raise "Wrong snapshot time on #{url}" unless live["data-fetched"] == ENV["README_FETCHED_AT"]
  end
  raise "Missing or duplicate title on #{url}" unless doc.css("h1").map(&:text) == [project["name"]]
  raise "Incorrect repository on #{url}" unless doc.at_css(".project-meta a")["href"].end_with?("/#{project['repo']}")
  raise "Unexpected active content" if body.at_css("script,iframe,object,form,style")
  raise "Broken details on #{url}" if body.at_css("details h2") || body.text.include?("</summary>")
  doc.css("a[href^='#']").each do |a|
    fragment = a["href"].delete_prefix("#")
    raise "Broken anchor #{fragment} on #{url}" unless doc.at_css("[id='#{fragment}']")
  end
  doc.css("img[src^='/']").each do |img|
    raise "Missing image on #{url}" unless File.file?(File.join("_site", img["src"]))
  end
end

puts "Checked the homepage, project index and #{urls.size} project pages."
