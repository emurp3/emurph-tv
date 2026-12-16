#!/usr/bin/env bash
# Publish a current EMurph TV APK to the public Downloader site (Netlify site emurph-tv-download).
#
# The AFTVnews Downloader code 8730063 resolves to:
#   https://emurph-tv-download.netlify.app/EMurph-TV-nightly.apk
# so this site - and only this site - decides what the public Downloader link serves.
#
# Requires: NETLIFY_AUTH_TOKEN for the Netlify account that owns the site (Personal access token,
#           Netlify UI: User settings -> Applications -> Personal access tokens).
# Usage:    NETLIFY_AUTH_TOKEN=nfp_xxx ./scripts/netlify-publish.sh EMurph-TV-1.7.1.apk [site-name]
set -euo pipefail
APK="${1:?usage: NETLIFY_AUTH_TOKEN=... $0 <apk-path> [site-name]}"
SITE="${2:-emurph-tv-download}"
: "${NETLIFY_AUTH_TOKEN:?NETLIFY_AUTH_TOKEN is required}"
[ -f "$APK" ] || { echo "APK not found: $APK" >&2; exit 1; }

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
cp "$APK" "$TMP/EMurph-TV-nightly.apk"
SUM=$(sha256sum "$TMP/EMurph-TV-nightly.apk" | cut -d' ' -f1)
AAPT2=$(command -v aapt2 || ls "${ANDROID_HOME:-$HOME/android-sdk}"/build-tools/*/aapt2 2>/dev/null | sort -V | tail -1 || true)
VER=$("$AAPT2" dump badging "$TMP/EMurph-TV-nightly.apk" 2>/dev/null | sed -n "s/.*versionName='\([^']*\)'.*/\1/p" | head -1 || true)
cat > "$TMP/index.html" <<HTML
<!doctype html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>EMurph TV Download</title><style>body{margin:0;font-family:Arial,sans-serif;background:#050714;color:#fff;display:grid;place-items:center;min-height:100vh}.card{max-width:620px;padding:40px;border:1px solid #26304c;border-radius:22px;background:linear-gradient(145deg,#0b1024,#080a13);box-shadow:0 0 35px rgba(24,92,255,.25)}h1{font-size:42px;margin:0 0 10px}.red{color:#ef3340}.sub{color:#aeb7ce;margin-bottom:28px}.btn{display:inline-block;padding:16px 24px;border-radius:12px;text-decoration:none;color:#fff;font-weight:700;background:linear-gradient(90deg,#1268ff,#d51d3e)}small{display:block;margin-top:20px;color:#8791a9}</style></head><body><main class="card"><h1>EMurph <span class="red">TV</span></h1><p class="sub">EMurph TV ${VER:-1.7.1} for Fire TV / Android TV</p><a class="btn" href="/EMurph-TV-nightly.apk">Download EMurph TV APK</a><small>SHA-256 ${SUM}<br>Only install apps from sources you trust.</small></main></body></html>
HTML
echo "$SUM  EMurph-TV-nightly.apk" > "$TMP/SHA256SUMS.txt"
(cd "$TMP" && zip -q -r "$TMP/site.zip" .)

SITE_ID=$(curl -fsS -H "Authorization: Bearer $NETLIFY_AUTH_TOKEN" "https://api.netlify.com/api/v1/sites/$SITE" | python3 -c 'import sys,json;print(json.load(sys.stdin)["id"])')
echo "Site $SITE id=$SITE_ID"
DEPLOY=$(curl -fsS -X POST -H "Authorization: Bearer $NETLIFY_AUTH_TOKEN" -H "Content-Type: application/zip" --data-binary @"$TMP/site.zip" "https://api.netlify.com/api/v1/sites/$SITE_ID/deploys")
DEPLOY_ID=$(echo "$DEPLOY" | python3 -c 'import sys,json;print(json.load(sys.stdin)["id"])')
echo "Deploy $DEPLOY_ID submitted; waiting for ready..."
for i in $(seq 1 40); do
  STATE=$(curl -fsS -H "Authorization: Bearer $NETLIFY_AUTH_TOKEN" "https://api.netlify.com/api/v1/sites/$SITE_ID/deploys/$DEPLOY_ID" | python3 -c 'import sys,json;print(json.load(sys.stdin)["state"])')
  case "$STATE" in
    ready) echo "DEPLOYED $SITE (EMurph-TV-nightly.apk sha256=$SUM)"; exit 0 ;;
    error|failed) echo "Deploy state: $STATE" >&2; exit 1 ;;
  esac
  sleep 5
done
echo "Timed out waiting for deploy $DEPLOY_ID" >&2; exit 1
