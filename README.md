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

## Installing it in Pi Desktop (SoloHost)

Taz Trading is published to the SoloHost Discover directory as `mtzyousif/taz-trading`. Pi Desktop
installs it from the public image `ghcr.io/mtzyousif/taz-trading:1.0.0`; nothing is built on the
user's machine.

Two failures hit the machine this was first installed on. Both are written down because the error
message names neither cause.

### "Docker isn't running" while Docker is running

The installer refused with *Docker daemon is not running or not reachable* while `docker ps` worked
in a terminal. The daemon was rejecting Pi Desktop's client on its minimum API version, not
reporting a stopped daemon.

Observed on that machine: Docker Engine **29.7.2**, server API **1.55**. After the change below the
server reports API **1.55** with a minimum of **1.24**, and the install went through.

Fix: add the top-level key `min-api-version` to the Docker daemon configuration, then restart Docker.

- Docker Desktop: **Settings -> Docker Engine**, add `"min-api-version": "1.24"` beside the
  existing keys, keep the JSON valid, then **Apply & Restart**.
- On Windows the file behind that screen is `C:\Users\<you>\.docker\daemon.json`.

```json
{
  "min-api-version": "1.24"
}
```

This is a workaround that worked on one machine with those versions, not a claim that every Docker
Engine 29 install needs it. If your install works, leave the daemon configuration alone.

### "Couldn't start the app" once, right after installing

The first start after the install can still fail with the same Docker message even with the daemon
configured above. Restart the app once from Pi Desktop and it starts.

Verified on that machine on 17 December 2026: the app shows RUNNING inside Pi Desktop on port
**18777** (`http://127.0.0.1:18777`), the image is `ghcr.io/mtzyousif/taz-trading:1.0.0` with digest
`sha256:725303965357c50ab8e219be5506bb63c65f19bb79fc8ae24edc656a39265a21`, and the chart renders
live OKX data.
