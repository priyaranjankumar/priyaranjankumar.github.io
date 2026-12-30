# frozen_string_literal: true

require "json"
require "kramdown-parser-gfm"
require "sanitize"
require "uri"

module Portfolio
  class ProjectPages < Jekyll::Generator
    def generate(site)
      projects = site.data.fetch("projects")
      owner = site.data.fetch("socials").fetch("github_username")
      if ENV["README_FETCHED_AT"]
        versions = JSON.parse(File.read(site.in_source_dir("assets", "readme-versions.json"))).fetch("readmes")
      end
      projects.each_with_index do |project, index|
        repo = project.fetch("repo")
        github = "https://github.com/#{owner}/#{repo}"
        source = File.read(site.in_source_dir("_readmes", "#{repo}.md"))
        body, sections = render_readme(source, github, project["diagram"])
        page = Jekyll::PageWithoutAFile.new(site, site.source, "projects/#{project.fetch('slug')}", "index.html")
        page.data.merge!(
          "layout" => "project", "title" => project.fetch("name"), "project" => project,
          "description" => project.fetch("description"), "github" => github,
          "sections" => sections, "readme" => body, "next_project" => projects[(index + 1) % projects.size]
        )
        if versions
          page.data["readme_sha"] = versions.fetch(repo)
          page.data["readme_fetched_at"] = Integer(ENV.fetch("README_FETCHED_AT"))
        end
        site.pages << page
      end
    end

    # README content is data, never a Liquid template. Only allow documentation markup.
    MARKUP = {
      elements: %w[h1 h2 h3 h4 h5 h6 p br hr ul ol li blockquote em strong del a
                   pre code table thead tbody tr th td details summary kbd sup sub],
      attributes: { "a" => %w[href], "ol" => %w[start], "code" => %w[class] },
      protocols: { "a" => { "href" => ["https", "http", :relative] } },
      remove_contents: %w[script style iframe object template]
    }.freeze

    def render_readme(markdown, github, diagram)
      # The page supplies the title, artwork and navigation in place of the README banner.
      source = markdown.sub(/\A<div align="center">.*?<\/div>/m, "")
      # GitHub allows block Markdown inside details, but summary is inline HTML.
      source = source.gsub("<summary>", '<summary markdown="0">')
      html = Kramdown::Document.new(source, input: "GFM", hard_wrap: false,
        parse_block_html: true, syntax_highlighter: nil).to_html
      doc = Nokogiri::HTML5.fragment(html)
      doc.css("h1").remove
      # Keep the destinations of linked badges, without loading third-party images.
      doc.css("a img").each { |image| image.parent.content = image["alt"] || "Link" }
      doc = Nokogiri::HTML5.fragment(Sanitize.fragment(doc.to_html, MARKUP))

      sections = []
      used = { "top" => true, "about" => true }
      doc.css("h2, h3, h4, h5, h6").each do |heading|
        title = heading.text.sub(/\A[^\p{Alnum}]+/, "")
        heading.content = title
        base = Jekyll::Utils.slugify(title)
        id = base
        suffix = 0
        id = "#{base}-#{suffix += 1}" while used.key?(id)
        used[id] = true
        heading["id"] = id
        sections << { "id" => id, "title" => title } if heading.name == "h2"
      end

      doc.css("a[href]").each do |link|
        path = link["href"]
        next if path.start_with?("#", "https://", "http://")
        kind = path.end_with?("/") ? "tree" : "blob"
        link["href"] = URI.join("#{github}/#{kind}/HEAD/", path).to_s
      end
      doc.css("table").each { |table| table.wrap('<div class="table-scroll" tabindex="0"></div>') }
      if diagram && (code = doc.at_css("pre > code.language-mermaid"))
        # This static diagram matches the checked-in flowchart. Keep the source accessible.
        pre = code.parent
        pre.wrap("<details></details>")
        pre.add_previous_sibling("<summary>Diagram source</summary>")
        image = Nokogiri::XML::Node.new("img", doc.document)
        image["alt"] = diagram.fetch("alt")
        image["src"] = diagram.fetch("src")
        link = Nokogiri::XML::Node.new("a", doc.document)
        link["href"] = image["src"]
        link.add_child(image)
        pre.parent.add_previous_sibling(link)
      end
      [doc.to_html, sections]
    end
  end
end
