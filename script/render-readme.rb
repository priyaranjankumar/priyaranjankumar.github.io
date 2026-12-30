# frozen_string_literal: true

require "jekyll"
require "json"
require_relative "../_plugins/project_pages"

repository = ENV.fetch("GITHUB_REPOSITORY")
owner, repo = repository.split("/", 2)
project = YAML.safe_load_file("_data/projects.yml").find { |item| item["repo"] == repo }
abort "Unknown repository" unless owner == "priyaranjankumar" && project
sha = JSON.parse(File.read("assets/readme-versions.json")).fetch("readmes").fetch(repo)
source = File.read("_readmes/#{repo}.md")
html, = Portfolio::ProjectPages.new.render_readme(source, "https://github.com/#{repository}", project["diagram"])
abort "No readable content" if Nokogiri::HTML5.fragment(html).text.strip.empty?

# Publish only the rendered data and a link back to the existing portfolio URL.
Dir.mkdir("_publication")
payload = { repo: repo, sha: sha, fetched_at: Integer(ENV.fetch("README_FETCHED_AT")), html: html }
File.write("_publication/readme.json", JSON.generate(payload))
url = "/projects/#{project.fetch('slug')}/"
File.write("_publication/index.html", <<~HTML)
  <!doctype html>
  <html lang="en"><meta charset="utf-8"><title>Project documentation</title>
  <link rel="canonical" href="#{url}"><meta http-equiv="refresh" content="0;url=#{url}">
  <a href="#{url}">Read the project documentation</a></html>
HTML
