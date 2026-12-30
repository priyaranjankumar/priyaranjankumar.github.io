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

A push that changes `README.md` on a project's default branch runs that repository's `.github/workflows/portfolio-readme.yml`. The [shared workflow](.github/workflows/render-readme.yml) reads just that public README, applies the same formatting as the portfolio and publishes `/<repository>/readme.json` using the project's own GitHub Pages deployment. Each run uses GitHub's temporary permissions. There is no shared secret or scheduled job.

When someone opens a project page, [projects.js](assets/projects.js) requests that project's file once. A newer README replaces the body and table of contents together. GitHub Pages caching can delay updates. Without JavaScript, or if the request fails, the page still shows the copy from the last portfolio build.

[Publish portfolio](https://github.com/priyaranjankumar/priyaranjankumar.github.io/actions/workflows/deploy.yml) refreshes all five static copies on pushes to master. The [manifest](https://priyaranjankumar.github.io/assets/readme-versions.json) tracks those static copies only. To refresh them manually, run `gh workflow run deploy.yml` here. To republish just one project, run `gh workflow run portfolio-readme.yml` in that project's repository.

For a new project, add its entry and snapshot here, enable GitHub Pages with GitHub Actions in the project repository, and copy the [project trigger](https://github.com/priyaranjankumar/homelab-cli/blob/master/.github/workflows/portfolio-readme.yml). Adjust the repository name and branch, then run the trigger once to publish the first copy.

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
