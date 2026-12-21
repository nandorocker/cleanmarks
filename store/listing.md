# Store listing copy

Paste-ready text for the Chrome Web Store and Firefox Add-ons (AMO). Keep in sync with the product page and `README.md`.

- Name: **Cleanmarks**
- Homepage: https://apps.nan.do/cleanmarks/
- Support / issues: https://github.com/nandorocker/cleanmarks/issues
- Privacy policy: https://apps.nan.do/cleanmarks/privacy/
- Source code: https://github.com/nandorocker/cleanmarks (MIT)
- Category: Chrome "Productivity"; AMO "Bookmarks"

## Short description (Chrome limit 132 characters)

Find dead bookmarks and clear them out. No account, no server. Your bookmarks stay on your device.

## Summary (AMO limit 250 characters)

A fresh start for your bookmarks. Cleanmarks checks your bookmarks for dead and moved links, lets you review the results, and moves the ones you pick to a Deleted Bookmarks folder. No account, no server.

## Detailed description

A fresh start for your bookmarks.

Keep the good finds. Clear out the dead ends. Cleanmarks checks your bookmarks and shows you which links no longer work, so you can tidy up in a few clicks.

How it works
- Open the Cleanmarks sidebar and start a scan.
- Each bookmarked page is checked from your own browser. Results are sorted into likely dead, needs review, redirected and fine.
- Pick what to clear. Cleanmarks moves it to a "Deleted Bookmarks" folder first, so nothing vanishes by surprise. Delete it permanently only when you are sure.

Private by design
- No account, no server, no analytics, no ads.
- Your bookmarks and scan results stay in your browser.
- Cleanmarks only contacts the websites you bookmarked, to see whether they still respond, at a gentle pace per site.

This is a free beta. Cleanmarks can remove bookmarks, so back up your bookmarks first. Ideas and bugs are welcome on GitHub.

Open source (MIT): https://github.com/nandorocker/cleanmarks

## Chrome: single purpose

Cleanmarks has one purpose: finding bookmarks whose pages no longer work and helping the user remove them.

## Permission justifications

**bookmarks**: Reads the user's bookmark tree to list the URLs to check, and moves or removes the bookmarks the user selects in the review screen.

**storage**: Saves the user's settings and a short-lived cache (up to 7 days) of scan results in `storage.local`, so repeat scans are faster. Nothing is synced or sent anywhere.

**host permissions (`<all_urls>`)**: Bookmarks can point to any website, so the extension must request each bookmarked URL (a HEAD request, falling back to GET) to see if it still responds and where it redirects. Requests omit cookies and credentials, are rate-limited per domain, and page bodies are not downloaded. Only the resulting status and redirect target are kept, in local extension storage for up to 7 days, and nothing is transmitted to the developer or any third party. There is no narrower host pattern that would work, because the set of hosts is whatever the user has bookmarked.

**sidePanel** (Chrome): Shows the Cleanmarks interface in the browser side panel. Firefox uses `sidebar_action`, which needs no permission.

## Chrome: privacy practices tab

- Remote code: **No**. All code is in the package. No eval, no remotely hosted scripts.
- Data collected: **none**. Leave every data-type box unchecked.
- Certify all three: data is not sold to third parties, not used for unrelated purposes, not used for creditworthiness or lending.
- Note for the "web history" and "website content" boxes: bookmarks are read locally and never transmitted to the developer or any third party. The only network traffic is the user's own browser requesting the bookmarked sites.

## Firefox (AMO)

- Add-on ID: `cleanmarks@nan.do`.
- Data collection: declared as `none` in `manifest.json` (`data_collection_permissions.required = ["none"]`). The extension transmits nothing to the developer or any third party.
- Licence: MIT.
- Minimum Firefox version: 140.

### Notes to reviewers

Cleanmarks reads the user's bookmarks, requests each bookmarked URL from the browser to check if it is alive, then lets the user move selected bookmarks to a "Deleted Bookmarks" folder. It makes no other network requests and has no remote code, analytics or accounts.

The code is bundled with Vite (TypeScript source). The source archive is attached. To reproduce the submitted build:

1. Node.js 24 (`^22.12`, `^24` and `>=26` are supported), npm 10 or newer.
2. `npm ci`
3. `npm run build:firefox`. Output is in `dist/firefox`, unminified.

`web-ext lint` reports 0 errors and 2 `UNSAFE_VAR_ASSIGNMENT` warnings for `innerHTML` in the sidebar (`src/sidebar/ui.ts`, `motion.ts`). The markup is a static template, and every interpolated bookmark value (title, URL, folder, ids) goes through an HTML-escape function first.

To try it: add a few bookmarks (include a dead one such as `https://example.com/this-page-does-not-exist`), open the Cleanmarks sidebar (View > Sidebar > Cleanmarks, or the toolbar button) and start a scan. `webextension-polyfill` is bundled unmodified (MPL-2.0).

## Screenshots and promo images

Generated into `store/assets/` (see `store/assets/README.md`):

- Chrome screenshots: 1280×800 PNG
- Chrome small promo tile: 440×280 PNG
