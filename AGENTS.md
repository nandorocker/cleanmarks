# Cleanmarks

Browser extension (Chrome + Firefox, Vite + TypeScript) that finds dead bookmarks and helps clear them out.

## Commands
- `npm test`, `npm run typecheck`, `npm run build:chrome|firefox`
- `npm run package` builds both targets and zips them into `dist/`

## Releasing
- Version lives in `package.json`. Firefox uses the numeric `manifest.json` version, Chrome gets `version_name` from `manifest.chrome.json`.
- Pushing a `v*` tag runs `.github/workflows/release.yml`, which tests, packages and publishes a GitHub release. Tags containing `-` are pre-releases.
- Release notes come from `.github/release-notes.md` (install steps, `VERSION` is substituted).
- Firefox: the signed `.xpi` comes from AMO (unlisted) after submitting `dist/cleanmarks-firefox-*.zip` plus the source zip. Download it from the add-on's Developer Hub versions page and `gh release upload` it as `cleanmarks-firefox-<version>.xpi`; the site's Firefox button links to it.
- Bump both `package.json` (via `npm version --no-git-tag-version`) and the numeric `version` in `manifest.json`; update `tests/version.test.ts` and `tests/sidebar/workflow.test.ts`.

## Product site
- The landing page lives in a separate repo: `~/code/apps` (github.com/nandorocker/apps), published at https://apps.nan.do/cleanmarks/. In T3 it's the "apps.nan.do" project.
- Source: `templates/cleanmarks.mjs`, `cleanmarks/`, `site.config.json`. `docs/` is generated and committed (GitHub Pages deploys from `main`/`docs`). Run `npm run build && npm run check` there, commit source and `docs/` together, push `main`.
- Download buttons are set per browser in `site.config.json` (`null` = disabled). After each release, update the URLs there.
- The site's screenshot and icon are copied from this repo (see its README for the pinned commit). Refresh them when the UI changes.
- Check `git status` in `~/code/apps` first: it may hold someone's uncommitted work. Use a `git worktree` off `origin/main` instead of committing over it.

## Store submissions
- Paste-ready copy, permission justifications and reviewer notes: `store/listing.md`. Images: `store/assets/` (regenerate with `bash store/render.sh`).
- Privacy policy: https://apps.nan.do/cleanmarks/privacy/ (source in the apps repo, `templates/privacy.mjs`). Update it if network or storage behavior changes.
- Firefox add-on ID is `cleanmarks@nan.do` (permanent). `npm run package` also writes a source zip for AMO review.
- After a store approves a listing, put its URL in the apps repo `site.config.json`.
