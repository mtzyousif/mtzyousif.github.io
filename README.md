# mtzyousif.github.io

This repository serves the user site at **https://mtzyousif.github.io/**.

## What is where

| Path | What it is |
| --- | --- |
| `/` | The **deployed copy** of Taz Trading (production build). |
| `/testnet/` | The testnet build of the same app, with its own saved data. |
| `/landing/` | The old landing page, kept working at https://mtzyousif.github.io/landing/. |
| `/validation-key.txt` | Pi domain-ownership validation key. **Do not edit, move or reformat it.** It must stay at the root, exactly as the portal issued it, or domain verification fails. |

## This copy is generated, not the source

The source of truth is **https://github.com/mtzyousif/taz-trading-app** (branch `main`).
This repository holds a copy of its production build because the Pi Developer Portal
only accepts a root domain as the app URL, and a project path is rejected
("Frontend URL must be a root domain. Paths are not allowed.").

To update it after a change lands in `taz-trading-app`:

```
git clone https://github.com/mtzyousif/taz-trading-app.git /tmp/taz
cp /tmp/taz/app.js /tmp/taz/styles.css /tmp/taz/privacy.html /tmp/taz/pi-config.js /tmp/taz/index.html .
cp /tmp/taz/favicon.svg /tmp/taz/favicon-16.png /tmp/taz/favicon-32.png \
   /tmp/taz/apple-touch-icon.png /tmp/taz/header-mark.svg .
rm -rf venues testnet && cp -r /tmp/taz/venues . && cp -r /tmp/taz/testnet ./testnet
# og:url and canonical already point at https://mtzyousif.github.io/ and
# https://mtzyousif.github.io/testnet/ in the source, so the copy needs no edit.
```

Do not edit the app files here directly: the next copy overwrites them.

The app uses only relative paths and has no service worker, so it runs the same at a
root domain as it did at `/taz-trading-app/`.
