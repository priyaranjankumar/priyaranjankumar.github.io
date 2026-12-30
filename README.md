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

The homepage and [project index](https://priyaranjankumar.github.io/projects/) share `_data/projects.yml`. Each entry maps a public repository to a stable URL under `/projects/<slug>/`. Jekyll generates the pages during the build. Readers do not need to connect to GitHub’s API.

### Automatic updates

[Publish portfolio](https://github.com/priyaranjankumar/priyaranjankumar.github.io/actions/workflows/deploy.yml) checks the default branch of each listed project at minutes 07, 22, 37 and 52 of every hour. GitHub may delay runs or disable scheduled workflows after 60 days of repository inactivity. See [GitHub’s schedule documentation](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule).

The workflow reads public READMEs with its short-lived GitHub token. It compares the README versions and the portfolio commit with the [live manifest](https://priyaranjankumar.github.io/assets/readme-versions.json). When the versions match it skips the build and deployment. A push to master always rebuilds. To check immediately, run `gh workflow run deploy.yml`. To force a rebuild, run `gh workflow run deploy.yml -f force=true`.

Actions refreshes Markdown only in its temporary checkout. It never pushes commits or writes to project repositories. A failed download, private repository, invalid build or failed test leaves the last published site in place. Check the workflow log if a page falls behind.

### Local preview and editing

The committed `_readmes/` files support offline builds. For the launcher and Touchégg, the original source copies in `_readmes/original/` let Git merge upstream edits with the portfolio’s existing corrections. If both sides change the same lines, the upstream README takes precedence.

To refresh one local copy, use Bash, Git, jq and the GitHub CLI. Omit the name to refresh all of them.

```sh
gh auth status
bash script/sync-readmes homelab-cli
git diff -- _readmes/
bundle exec jekyll build
bundle exec ruby test/projects.rb
bash test/readme-sync.sh
```

Project names, summaries, thumbnails, the Download Gateway preview and the architecture illustration are maintained in this repository. The site formats the README body, converts linked badges to text links and skips remote images.
