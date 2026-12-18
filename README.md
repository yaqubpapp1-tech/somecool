# Tokyo Grid

A lightweight, responsive web launchpad with a Tokyo-at-night palette, animated rain, search, and bookmarks you can add or remove. It uses plain HTML, CSS, and JavaScript, so there is no build step or frontend framework.

The search box and site cards open the destination directly in a new tab. This project does not proxy traffic or bypass network restrictions. Custom bookmarks are stored in the browser on the current device.

## Preview locally

Install Node.js, open a terminal in this folder, then run:

```powershell
npm install
npm run dev
```

Open the local address Wrangler prints in your browser.

## Publish on Cloudflare

You need a Cloudflare account. In a terminal opened in this folder, run:

```powershell
npm install
npx wrangler login
npm run deploy
```

Wrangler uploads the static files from `public/` and prints the deployed address. Cloudflare's current static-site setup uses Workers Static Assets and `wrangler deploy`; see [Cloudflare's static assets guide](https://developers.cloudflare.com/workers/static-assets/) and [getting started guide](https://developers.cloudflare.com/workers/static-assets/get-started/).

## Customize

- Edit the starter links in `public/index.html`.
- Use **Add a site** in the page to save personal bookmarks. They are kept in that browser's local storage.
- Change the search provider by editing the URL in the `searchForm` submit handler in `public/index.html`.
- Run `./make-zip.ps1` in PowerShell to create `tokyo-launchpad.zip` in the parent `outputs/` folder. The archive contains the Cloudflare config, source files, and GitHub files.
