# BoobTube

Like YouTube, only for grown-ups. An open-source, adults-only (18+) video site with an age gate up front.

Nothing is banned here just for being grown-up content — swearing, comedy, opinions, adult themes are all welcome. The only hard rules are the law and the obvious: no minors ever, only upload what you have rights to, and keep it legal where you host it.

**No explicit content ships in this repo.** It's a clean starter: age gate, video grid, watch view, and upload-by-URL form.

## What's in here

- `index.html` — static web front-end. Open it in a browser, no build step.
  - 18+ age gate (enter / exit, remembered for the session)
  - Video grid with search + category chips
  - Watch view (HTML5 video / YouTube / Vimeo embed by URL)
  - Upload-by-URL form (adds to the grid locally; wire it to your backend to persist)
- `manifest.webmanifest`, `sw.js`, and `icons/icon.svg` — installable PWA app shell and icon.
- `LICENSE` — MIT

## Run it

```bash
# A static server is required for PWA installation and offline support.
python3 -m http.server 8000
# then visit http://localhost:8000
```

Install it from the browser menu on a supported mobile browser, or use the
in-page Install app button when the browser offers installation. Production
hosting must use HTTPS; PWA installation and the service worker do not work
when opening the HTML file directly.

## Before going public

- **Age verification:** a click-through 18+ gate is a starter, not legal compliance. Many states/countries require real age verification for adult sites. Get legal advice before going public.
- **Content rules:** only host content you have rights to, keep records where required (e.g. 18 U.S.C. §2257 in the US for adult material), and never host anything involving minors — zero tolerance.
- **App stores:** this adults-only project is not intended for Google Play distribution. Store policies restrict pornography and sexually gratifying content.

## License

MIT — see `LICENSE`. By DYE PRODUCTIONS.
