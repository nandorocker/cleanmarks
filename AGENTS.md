# Cleanmarks

Browser extension (Chrome + Firefox, Vite + TypeScript) that finds dead bookmarks and helps clear them out.

## Commands
- `npm test`, `npm run typecheck`, `npm run build:chrome|firefox`
- `npm run package` builds both targets and zips them into `dist/`

## Releasing
- Version lives in `package.json`. Firefox uses the numeric `manifest.json` version, Chrome gets `version_name` from `manifest.chrome.json`.
- Pushing a `v*` tag runs `.github/workflows/release.yml`, which tests, packages and publishes a GitHub release. Tags containing `-` are pre-releases.
- Edit the release notes afterwards with the install steps (see v1.0.0-beta.1).

## Product site
- The landing page lives in a separate repo: `~/code/apps` (github.com/nandorocker/apps), published at https://apps.nan.do/cleanmarks/. In T3 it's the "apps.nan.do" project.
- Source: `templates/cleanmarks.mjs`, `cleanmarks/`, `site.config.json`. `docs/` is generated and committed (GitHub Pages deploys from `main`/`docs`). Run `npm run build && npm run check` there, commit source and `docs/` together, push `main`.
- Download buttons are set per browser in `site.config.json` (`null` = disabled). After each release, update the URLs there.
- The site's screenshot and icon are copied from this repo (see its README for the pinned commit). Refresh them when the UI changes.
- Check `git status` in `~/code/apps` first: it may hold someone's uncommitted work. Use a `git worktree` off `origin/main` instead of committing over it.
