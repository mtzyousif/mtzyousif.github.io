# Taz Trading - static site served by nginx over plain HTTP (port 80).
# The app is a browser-only static build: no server-side code, no build step.
# Base image pinned to the nginx stable line on Alpine.
FROM nginx:1.30.9-alpine

# The version the image reports about itself. The publish workflow passes the
# release version (for example 1.1.0) as APP_VERSION. A plain local build says
# "dev", so an unversioned build never claims to be a published release.
ARG APP_VERSION=dev

LABEL org.opencontainers.image.title="Taz Trading" \
      org.opencontainers.image.description="Live crypto charting, signal scoring and position-size risk planning. Paper trading only." \
      org.opencontainers.image.source="https://github.com/mtzyousif/mtzyousif.github.io" \
      org.opencontainers.image.version="${APP_VERSION}"

# Pi Desktop embeds this app in a webview, and the app calls public exchange
# APIs directly from the browser. The stock nginx config sends no
# X-Frame-Options and no Content-Security-Policy, so the embed and those API
# calls keep working. Do not add framing headers here.
WORKDIR /usr/share/nginx/html

# Root page and shared assets
COPY index.html app.js styles.css pi-config.js privacy.html terms.html validation-key.txt ./
COPY favicon.svg favicon-16.png favicon-32.png apple-touch-icon.png header-mark.svg ./
# Exchange adapters, one file per venue
COPY venues/ ./venues/
# Testnet build, served at /testnet/
COPY testnet/ ./testnet/

EXPOSE 80
