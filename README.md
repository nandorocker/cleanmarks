# Cleanmarks

A fresh start for your bookmarks. Cleanmarks scans your bookmarks, finds links that are dead, moved or unreachable, and lets you clear them out. It runs entirely in your browser, with no account and no server.

Product page: https://apps.nan.do/cleanmarks/

## Install the beta

Cleanmarks is not in the browser stores yet. Download a zip from the [latest release](https://github.com/nandorocker/cleanmarks/releases) and follow the install steps in the release notes.

Cleanmarks can delete bookmarks. Back up your bookmarks first.

## How it works

- Reads your bookmarks through the browser's bookmarks API.
- Requests each bookmarked URL directly from your browser to see whether it still works, with a per-domain rate limit. Nothing is sent to the developer or any third party.
- Caches scan results and settings in the extension's local storage.
- Deleted bookmarks go to a "Deleted Bookmarks" folder until you remove them permanently.

Permissions: `bookmarks` (read and delete bookmarks), `storage` (cache and settings), `sidePanel` (Chrome only, for the sidebar UI) and `<all_urls>` (to check bookmarked links on any site).

## Build from source

Requires Node `^22.12`, `^24` or `>=26`.

```sh
npm ci
npm test
npm run typecheck
npm run build:chrome    # outputs dist/chrome
npm run build:firefox   # outputs dist/firefox
npm run package         # builds both and zips them into dist/
```

Load `dist/chrome` as an unpacked extension at `chrome://extensions`, or load `dist/firefox/manifest.json` at `about:debugging#/runtime/this-firefox`.

Pushing a `v*` tag publishes a GitHub release with both zips.

## License

[MIT](LICENSE). Confetti code is adapted from [CodexBar](https://github.com/steipete/CodexBar) (MIT, see `licenses/`). The bundled `webextension-polyfill` is MPL-2.0.
