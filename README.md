# Priya Ranjan Kumar

[My portfolio](https://priyaranjankumar.github.io/) uses [al-folio](https://github.com/alshedivat/al-folio/tree/142556330922005ac11aa0ac888a13fcf8afd92f) and Jekyll. It uses the core About layout, custom includes and a small set of local assets.

Edit the introduction in `_pages/about.md`, work history in `_data/experience.yml`, the project list in `_data/projects.yml`, blog links in `_data/posts.yml` and social accounts in `_data/socials.yml`.

## Local preview

With Ruby 3.3 and Bundler installed, run the following commands.

```sh
bundle install
bundle exec jekyll serve
```

Open [localhost:4000](http://localhost:4000/). GitHub Actions builds and publishes the site from the master branch.

The upstream MIT license is included in [LICENSE](LICENSE). Font licenses are in [assets/fonts](assets/fonts).

## Project pages

The homepage and [project index](https://priyaranjankumar.github.io/projects/) share `_data/projects.yml`. Each entry maps a public repository to a stable URL under `/projects/<slug>/`. The Jekyll generator formats the local Markdown snapshot in `_readmes/<repo>.md` and creates section links at build time. Visitors can read the documentation without GitHub API requests.

### Refreshing documentation

Check the active account with `gh auth status`. From the portfolio checkout, use the GitHub CLI helper to refresh one project and inspect its changes.

```sh
bash script/sync-readmes homelab-cli
git diff -- _readmes/homelab-cli.md
bundle exec jekyll build
```

Omit the repository name to refresh all five. The helper only updates local Markdown. Review changes before committing, especially the edited Touchégg gesture table and GNOME extension installation instructions. The Download Gateway preview and architecture diagram are local images in `assets/img/`. Check them against any updated banner or Mermaid source. The site converts linked badges to text links and skips remote images.

Run `bundle exec ruby test/projects.rb` after a build to check the generated pages. Publishing a commit to master deploys the reviewed snapshots through GitHub Pages.
