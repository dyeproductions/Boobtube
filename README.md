# BoobTube

An open-source, adults-only (18+) video site starter — like YouTube, but for grown-ups, with an age gate up front.

**No explicit content ships in this repo.** It's a clean starter: age gate, video grid, upload-by-URL form, and a Roku channel skeleton. What you host is up to you — and up to the law where you host it.

## What's in here

- `index.html` — static web front-end. Open it in a browser, no build step.
  - 18+ age gate (enter / exit, remembered for the session)
  - Video grid with search + category chips
  - Watch view (HTML5 video / YouTube / Vimeo embed by URL)
  - Upload-by-URL form (adds to the grid locally; wire it to your backend to persist)
- `roku/` — Roku SceneGraph channel skeleton
  - `manifest`, `source/main.brs`, `components/MainScene.xml` + `.brs`
  - Age-gate screen first, then a video list placeholder
  - Note: the sideload-ready `boobtube-roku.zip` and the Roku artwork PNGs are not in this GitHub repo yet (binary files); they are in the local package. Add the `images/` PNGs referenced by `roku/manifest` and zip the contents of `roku/` (manifest at zip root) to build the sideload package from a clone.
- `LICENSE` — MIT

## Run the web version

```bash
# any static server works, or just open index.html
python3 -m http.server 8000
# then visit http://localhost:8000
```

## Sideload the Roku channel (dev mode)

1. On your Roku: Home x3, Up x2, Right, Left, Right, Left, Right → enable developer mode, set a dev password.
2. Browse to `http://<your-roku-ip>` and log in as `rokudev`.
3. Upload the `boobtube-roku.zip` you built (see note above — it is not in this repo yet) and install.

## Publishing — read this first

- **Roku Channel Store:** publishing needs your own Roku developer account, and Roku's store policies restrict adult content. A public adult channel will very likely be rejected; sideloading (dev mode) and private/non-certified channels are the realistic routes, and even those must follow Roku's terms.
- **Age verification:** a click-through 18+ gate is a starter, not legal compliance. Many states/countries require real age verification for adult sites. Get legal advice before going public.
- **Content rules:** only host content you have rights to, keep records where required (e.g. 18 U.S.C. §2257 in the US for adult material), and never host anything involving minors — zero tolerance.

## License

MIT — see `LICENSE`. By DYE PRODUCTIONS.
