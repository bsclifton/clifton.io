## clifton.io

The HTML / resources for the https://clifton.io personal site: a landing page, Cars (with photo
galleries), About, and Contact me.

This project uses [Jekyll](https://jekyllrb.com/) 4.4 with a customized version of the
[minima](https://github.com/jekyll/minima) 2.5 theme.

### Setup

Check out the [Quickstart](https://jekyllrb.com/docs/) guide on the Jekyll docs website. You'll
need Ruby and Bundler (currently developed with Ruby 3.2.1 and Bundler 2.6.9).

I personally use Windows and WSL2 for running this project on my machine (everything works great).

Once the pre-requisites are downloaded you can clone this repo and get started:
```sh
git clone git@github.com:bsclifton/clifton.io.git
cd clifton.io
bundle install
```

You can start serving the content so you can view it live. This will do
live reloads and you can browse by visiting http://localhost:4000
```sh
bundle exec jekyll serve
```

Changes to `_config.yml` or `_plugins/` need a restart of `jekyll serve` to take effect.
The build should print no warnings; if one shows up, it's coming from this repo.

To update gems: `bundle update`, then build and compare the output before and after (see
"Verifying changes" in [AGENTS.md](AGENTS.md)).

### How the site is put together

| Where | What |
|---|---|
| `index.md`, `cars.md`, `cars/`, `about.md`, `contact.md`, `404.html` | The pages |
| `_config.yml` | Site settings; `header_pages` sets the nav order (Cars, About, Contact me); `exclude` keeps non-site files (README, scripts, notes) from being published |
| `_data/accounts.yml` | The one list of my accounts on other sites (name, description, handle, link, icon). The Contact me page shows each as a card; other pages link to one by key, e.g. `{{ site.data.accounts.github.url }}` |
| `_data/sl320_gallery.yml`, `_data/sec560_gallery.yml` | The sections of each car's photo gallery (Exterior, Interior, ...), shown as an index on every gallery page |
| `_includes/`, `_layouts/` | Overrides of minima's header, head and default layout, plus the gallery index and the full-width home layout |
| `_plugins/minima_cleanup.rb` | Turns off minima extras the site doesn't use (the RSS feed and the old footer icons) |
| `assets/main.scss` | minima's styles plus this site's overrides |
| `assets/icons/` | Self-hosted icons for the Contact me page (see Attribution) |

Changes from stock minima: no footer (contact info lives on the Contact me page), no RSS feed,
no Google Analytics hook, and a custom header nav. [AGENTS.md](AGENTS.md) has the details.

Common edits:
- **Add or change an account:** edit `_data/accounts.yml`, put its icon in `assets/icons/`, and
  add the icon to Attribution below.
- **Add a gallery section:** create the page under `cars/` and add one entry to the car's file in
  `_data/`.
- **Add a file that isn't part of the site** (notes, scripts): add it to `exclude:` in
  `_config.yml`, or Jekyll will publish it.

### Deploying

Partially automated. Only really usable by Brian.
Will eventually be wired up to GitHub actions.

```
./upload.sh
scp ./install.sh brian@clifton.io:~/
ssh brian@clifton.io
./install.sh
```

Each deploy unpacks into a new dated release folder on the server, so files removed from the site
disappear on the next deploy.

### Things to keep an eye on

Last checked 2026-12-10.

- **Ruby version:** Ruby 3.2 reached end of life in March 2026. Move to a supported Ruby, then run
  `bundle install` and check the build.
- **minima 3.0:** minima 2.5.2 (2020) is the latest release. 3.0 exists only as an unreleased
  development branch; moving to it would mean porting the customizations above.
- **Sass 3.0:** minima 2.5.2's Sass uses syntax that a future Dart Sass 3.0 will remove. Its
  warnings are hidden (`sass: quiet_deps: true`). If Sass 3.0 ships before minima is fixed, pin
  `sass-embedded` below 2.0 in the Gemfile.
- **Gems held back by Jekyll 4.4:** liquid 5, rouge 5, json 3, terminal-table 4 and
  unicode-display_width 3 need a newer Jekyll.
- **Leftover config:** `_config.yml` still has the placeholder `email: your-email@example.com` (no
  longer used anywhere) and an empty site `description`.
- **Icons:** the brand icons come from Simple Icons v16.40.0. Brands occasionally update their
  logos or ask Simple Icons to remove them (LinkedIn did), so check the icons now and then.

### Attribution

The account icons on the Contact me page (`assets/icons/`) are brand logos, used only to link to
my profiles on those sites. They belong to their respective trademark owners.

- **YouTube, GitHub, X, eBay:** from [Simple Icons](https://simpleicons.org/) v16.40.0
  ([CC0 1.0](https://github.com/simple-icons/simple-icons/blob/develop/LICENSE.md)), colored per
  each brand's guidelines. The single-color eBay mark is split into its four letters with eBay's
  logo colors.
- **LinkedIn:** from the social icon set in the [minima](https://github.com/jekyll/minima) Jekyll
  theme ([MIT](https://github.com/jekyll/minima/blob/master/LICENSE.txt)), in LinkedIn blue.
- **Email (envelope):** drawn for this site; no attribution needed.
