#!/bin/bash
set -euo pipefail

# Restrict this deployment to the Beatriz account and the sales subdomain.
[ "$HOME" = "/home/beatr0022914" ] || { echo "Unexpected cPanel account" >&2; exit 1; }
RAIZES_REPO="$(cd "$(dirname "$0")/.." && pwd)"
RAIZES_TARGET="$HOME/raizes.beatrizjardim.com.br"
RAIZES_BACKUPS="$HOME/raizes-deploy-backups"
[ -d "$RAIZES_TARGET" ] && [ ! -L "$RAIZES_TARGET" ] || { echo "Invalid document root" >&2; exit 1; }
[ -s "$RAIZES_REPO/public/index.html" ] || exit 1
mkdir -p "$RAIZES_BACKUPS"
if [ -f "$RAIZES_TARGET/index.html" ]; then
  tar -czf "$RAIZES_BACKUPS/$(date -u +%Y%m%dT%H%M%SZ).tar.gz" -C "$RAIZES_TARGET" .
fi
cp -a "$RAIZES_REPO/public/assets" "$RAIZES_TARGET/"
cp -a "$RAIZES_REPO/public/app.js" "$RAIZES_REPO/public/styles.css" "$RAIZES_REPO/public/refinements.css" "$RAIZES_REPO/public/.htaccess" "$RAIZES_REPO/public/robots.txt" "$RAIZES_REPO/public/sitemap.xml" "$RAIZES_TARGET/"
cp -a "$RAIZES_REPO/public/index.html" "$RAIZES_TARGET/index.html"
printf 'Published Colecao Raizes: %s\n' "$(git -C "$RAIZES_REPO" rev-parse HEAD)"
