# Publishing the Downloader APK (Netlify site `emurph-tv-download`)

The public AFTVnews Downloader code **8730063** resolves to
`https://emurph-tv-download.netlify.app/EMurph-TV-nightly.apk`. That Netlify site decides what
everyone installing through Downloader gets, so the current build has to be deployed there.

## Why this step is not automated in CI

The Manus connector token cannot create Netlify credentials or log in to Netlify, and the site is not
connected to this GitHub repository (no `netlify.toml`, no Netlify GitHub app). The deploy therefore
needs the owner's Netlify token once; afterwards the workflow below can be repeated any time.

## Option A - one command (API)

```sh
export NETLIFY_AUTH_TOKEN=nfp_...   # Netlify UI: User settings -> Applications -> Personal access tokens
./scripts/netlify-publish.sh EMurph-TV-1.7.1.apk
```

This uploads the APK as `EMurph-TV-nightly.apk` plus a new index page, and waits until the deploy is live.
Verify afterwards:

```sh
curl -sL https://emurph-tv-download.netlify.app/EMurph-TV-nightly.apk | sha256sum
# must equal the SHA-256 of the released APK
```

## Option B - Netlify Drop (no token)

1. Open <https://app.netlify.com/drop> while logged in to the account that owns `emurph-tv-download`.
2. Drop a folder (or the ready-made zip) containing `index.html` and `EMurph-TV-nightly.apk`.
   The prepared bundle is `EMurph-TV-1.7.1-netlify-deploy.zip` (attached to release v1.7.1 as `EMurph-TV-1.7.1-netlify-deploy.zip`).
3. Netlify creates a *new* site for drops. Open the existing site `emurph-tv-download` instead:
   **Deploys -> Deploys -> Drag and drop your site output folder here**.

## Current build to publish

`EMurph-TV-1.7.1.apk` - package `app.emurph.tv`, version 1.7.1 (171), SHA-256
`89fd2c462be30ebea989a0b96a969b181dac91ca98d36ed24fb75f99f15bfb90` (see GitHub release v1.7.1).
