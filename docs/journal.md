# Architecture

Journal is a personal blog built with Jekyll and served by Cloudflare Pages at `journal.jaybulb.com`. Posts are Markdown files in `_posts/`. The site is static HTML. No backend, no database, no comments.

## How it runs

**Build:** Jekyll reads `_config.yml`, runs the posts through the Liquid templates and writes `_site/`.

**Deploy:** `scripts/deploy.sh` is the only publish path. It regenerates the graphs, lints the posts, commits and pushes graph files only for a new post, builds locally, ships `_site/` with `wrangler pages deploy` to the `journal-heyitsmejosh` project, then syncs the portfolio's post list. Regenerated copies of existing graphs are used for the build and then restored, so the ones in git are older than the live ones. A `git push` deploys nothing.

**CI:** `.github/workflows/test.yml` runs the Jekyll build and checks README file references on pushes and pull requests to `main`. It does not deploy.

## Structure

| File/Folder | What it owns |
|---|---|
| `_posts/` | All posts, named `YYYY-MM-DD-slug.md`. Front matter: layout, title, date, description, categories. |
| `_layouts/default.html` | Base page: head, stylesheets, theme script and toggle, service worker registration. |
| `_layouts/home.html` | Home page: header, the latest post in full, post list, footer. |
| `_layouts/post.html` | Post page: title, date and reading time, content, previous and next links. |
| `_includes/` | Shared snippets: header, footer, post list, post meta, theme script and toggle. |
| `_includes/headers/` | Hand-made SVG summary cards, inlined near the bottom of a post. |
| `_includes/graphs/` | Written by `scripts/graphs.py`: one commit chart per post, `year.svg` and `streak.html` (a number). Never hand-edited. |
| `assets/css/main.css` | Layout and typography. Defines no colours of its own. |
| `assets/og/` | Share images, one per post, written by `scripts/graphs.py`. |
| `brand/tokens.css` | Colours and fonts. `brand/BRAND.md` has the rules. |
| `index.html` | Home page, using the `home` layout. |
| `year.html` | `/year/`: a chart of commits per week with the posts marked. |
| `projects.html` | `/projects/`: each project in `_data/projects.yml` with the posts that name it. |
| `book/` | `/book/`: the posts as a short book, written by `scripts/gen-book.py`. |
| `_headers`, `_redirects` | Cloudflare Pages security headers and redirects for merged posts. |
| `sw.js` | Service worker. Pages are network first with the cache as an offline fallback. Other files are cache first, matched by full URL, so a bumped `?v=` fetches the new file. |

## Theme

`_includes/theme-script.html` sets `data-theme` on `<html>` before first paint, from `localStorage` or else the system setting. The toggle button saves the choice. System fonts, no webfonts.

## Scripts

| File | Purpose |
|---|---|
| `scripts/deploy.sh` | Publishes the site. |
| `scripts/graphs.py` | Draws the graphs from the git history of the repos next to this one, and the share images if `rsvg-convert` is installed. |
| `scripts/lint-posts.pk` | Checks the post rules, in [Plank](https://plank.jaybulb.com): word caps, no em dashes, emojis, hashes or version numbers. `lint-posts.py` has the same rules for a Mac without Plank, so change both. |
| `scripts/gen-book.py` | Rebuilds `book/index.html` from the posts. Run by hand. |
| `scripts/sync-portfolio.sh` | Updates the post list in the portfolio repo (`nulljosh.github.io`) and its iOS app, then commits and pushes there. |

## Kotlin Multiplatform

`kmp/` is a small Android and desktop reader. `kmp/shared` fetches and parses `feed.xml`, with tests. `kmp/composeApp` is the Compose UI and the two entry points. It is not part of the site build.

## Gotchas

- **Future dates publish:** `future: true` is set in `_config.yml`, so a post dated ahead goes live on the next deploy. There is no drafts workflow yet.
- **URLs come from the filename**, not the title: `YYYY-MM-DD-slug.md` becomes `/YYYY/MM/DD/slug/`.
- **Dates** use the `America/Vancouver` timezone.
- **CSS changes** need the `?v=` on both links in `_layouts/default.html` bumped.

<p class="src">Source: <a href="https://github.com/nulljosh/journal/blob/HEAD/docs/ARCHITECTURE.md">docs/ARCHITECTURE.md</a> in the journal repo.</p>
