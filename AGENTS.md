# AGENTS.md

Notes for AI coding agents (and humans) working on this repo. See README.md for setup, deploy
steps, an overview of the site, and things to keep an eye on (update that list as things change).

## What this is

Personal landing site for https://clifton.io, built with Jekyll and the minima theme.
Pages: home (`index.md`), Cars (`cars.md` + `cars/`), About (`about.md`), Contact me
(`contact.md`), and `404.html`. The header nav order is set by `header_pages` in `_config.yml`.
Accounts on other sites live only in `_data/accounts.yml`: the Contact me page lists all of
them as cards, and other pages link by key (e.g. `{{ site.data.accounts.github.url }}`). Each account's
`icon` is a self-hosted, brand-colored SVG in `assets/icons/`; sources and licenses are listed
under "Attribution" in README.md. Keep that list updated when adding an icon.
There is no blog: it was removed in Dec 2026 (old posts lived in `_posts/`, see git history).

## Dependency status (last checked 2026-12-10)

- **Jekyll 4.4.1**: the latest release. Run `bundle update` to refresh the other gems.
- **minima 2.5.2**: the latest version on RubyGems (from 2020). minima 3.0 exists only as
  `3.0.0.dev` on the GitHub master branch and has never been released as a gem. Moving to it
  would mean porting the customizations below, because 3.0 restructures its Sass, includes
  and social-link config.
- These gems have newer major versions that Jekyll 4.4 doesn't allow yet: liquid 5, rouge 5,
  json 3, terminal-table 4 and unicode-display_width 3. They can move once a newer Jekyll
  supports them.
- minima 2.5.2's Sass uses deprecated syntax (`@import`, `lighten`/`darken`). Those warnings are
  hidden with `sass: quiet_deps: true` in `_config.yml`; this repo's own Sass uses `@use` and
  builds warning-free, so new warnings mean something in this repo needs attention. minima's
  syntax will break only when a future Dart Sass 3.0 drops it (pin `sass-embedded` below 2.0
  if that happens before a fix).

To re-check: `bundle outdated` and `gem list '^minima$' --remote`.

## Rule: no trackers or ads

The site must not include analytics, trackers, ads, or third-party embeds/scripts/fonts of any
kind. Every resource loads from clifton.io. Check a production build
(`JEKYLL_ENV=production bundle exec jekyll build`) for external `src`/`href` URLs before shipping
anything that touches layouts, includes or plugins.

## Customizations on top of minima

- `_includes/header.html`: nav shows pages that have a `title`, uses `nav_title` when set,
  and skips pages with `show_in_nav: false`.
- No footer: `_layouts/default.html` is minima's default layout without the footer include, and
  `default-extended.html` leaves it out too. Contact links live on the Contact me page instead.
- `_plugins/minima_cleanup.rb`: turns off minima extras that `_config.yml` can't: drops the
  jekyll-feed generator (no `feed.xml`) and keeps the unused `minima-social-icons.svg` out of
  the build.
- `_includes/head.html`: minima's head without `{% feed_meta %}` (there is no feed) and without
  the Google Analytics include.
- `_layouts/default-extended.html`: full-width layout used by the home page.
- `assets/main.scss`: loads minima with `@use`, then overrides styles. The `.post-header` and `.post-title`
  rules are NOT blog leftovers: minima's `page` layout uses them on About and the car pages.

## Car galleries

- The 1994 SL320 gallery is split into topic pages (Exterior, Interior, Convertible top, Trunk, Wheels,
  Engine bay, Owner's manual): `cars/1994-sl320-gallery*.md`. Exterior is the gallery's main page
  at `/cars/1994-sl320/gallery/`. The section list lives in `_data/sl320_gallery.yml`, and
  `_includes/gallery-index.html` renders it as the index at the top and bottom of each page.
  To add a section, create the page and add one entry to the data file.
- The 1991 560SEC gallery works the same way (Exterior, Interior, Trunk, Engine bay):
  `cars/1991-560sec-gallery*.md`, with its section list in `_data/sec560_gallery.yml`.

## Gotchas

- Jekyll publishes any file without front matter as-is. When adding a file that isn't part of
  the site (notes, scripts, config), add it to `exclude:` in `_config.yml`.
- jekyll-feed is still installed (minima requires it, so it stays in Gemfile.lock) and Jekyll
  loads it through the theme. `_plugins/minima_cleanup.rb` stops it from generating anything.

## Verifying changes

Build to a scratch directory before and after a change, then diff the two outputs:

```sh
bundle exec jekyll build -d /tmp/site-before
# ...make changes...
bundle exec jekyll build -d /tmp/site-after
diff -r /tmp/site-before /tmp/site-after
```

Don't run `upload.sh` or `install.sh`: they deploy to the live server. Leave deploys to Brian.
