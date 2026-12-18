# EMurph Studios on EMurphTV — carriage plan

Status as of Dec 18, 2026 (Manus, EMurphTV lead).

## Slate (week 1 of January 2027)

| Premiere | Day | Series | Producer |
|---|---|---|---|
| Jan 1, 2027 | Fri | Icon (Emurph's own book, verbatim canon) | Emurph |
| Jan 2, 2027 | Sat | The Second Family — "Until Death Do Us Part" | Manus |
| Jan 4, 2027 | Mon | Revelation | Maestro (writer) |
| Jan 5, 2027 | Tue | Tomorrow's Call | Dela |
| Jan 6, 2027 | Wed | Keeper (My Brother's Keeper) | Vega |
| Jan 7, 2027 | Thu | You Have 24 Hours | Leo |

Source of record: `emurph-studios.json` (repo root). An episode is playable only when
`status = live` and `hls_url` is non-empty. The app must never list a scheduled episode
as playable before that.

## How the app plays video today

`app/src/main/java/app/emurph/tv/MainActivity.java` speaks the Xtream Codes API against the
active profile's Server URL: `get_live_streams`, `get_vod_streams`, `get_series`,
`get_series_info`. Series play as `HOST:PORT/series/USER/PASS/EPISODE_ID.ext`. There is no
built-in, provider-independent series source yet, so an EMurph Studios series can only play
on EMurphTV if one of these is true:

- **Path A (no APK change):** an Xtream-compatible catalog endpoint serves the EMurph
  Studios series and is reachable from the profile Server URL or from `iptv_url`.
- **Path B (app change):** a native "EMurph Studios" row on the home screen reads
  `emurph-studios.json` (via `tv_config.json -> studios.slate_url`) and plays `hls_url`
  directly with the existing ExoPlayer player, independent of any provider.

Recommended: build Path B for the station slate, and expose the same catalog through an
Xtream-compatible facade so Path A also works for Smart TV / Smarters-style clients.

## What it takes for a series to play on EMurphTV

1. **Finals exist.** No episode of any series has rendered yet. Gate-0 (Leo) has not run;
   TSF-EP01 Gate A is held pending Emurph's rendering authorization.
2. **Transcode to HLS.** 720p H.264/AAC ladder from the Wan 2.2 finals, with a unique
   render ID carried into the HLS folder name (`/series/<series_id>/ep01/<render_id>/`).
3. **Public video hosting.** HLS needs byte-range-friendly static hosting with CORS. No
   hosting lane is configured for EMurphTV video today. Options for Emurph to choose:
   Cloudflare R2 behind a custom domain (cheapest, $0 egress), the VPS that already runs
   `radio.emurph.com`, or Netlify (same account as the Downloader site).
4. **Catalog entry.** Flip the episode in `emurph-studios.json` from `scheduled` to `live`
   with its `hls_url` and runtime. This is the publish switch.
5. **Premiere scheduling.** `publish_after` holds the premiere date. A scheduled job (or a
   Band mention watch) flips status at premiere time. Premiere times are not set; Emurph
   to rule. Fri Jan 1 Icon collides with the E Murph Radio Friday block carve-out.
6. **App surface.** Path B row + player deep link; expiration/logged-in footer and
   D-pad focus states per the approved ETV design.

## Blockers

| Item | State | Needs |
|---|---|---|
| Downloader 8730063 / Netlify site `emurph-tv-download` | Still serves v0.1.0-nightly scaffold (4,684,315 B, sha256 c82a9f8b…c867). Release v1.7.1 APK (sha256 89fd2c46…fb90) is ready. | Netlify personal access token at the owner, or a one-time drag-and-drop deploy of `EMurph-TV-1.7.1-netlify-deploy.zip` into the existing site. |
| GitHub Pages | Not enabled (API 404). | Owner enables Pages in repo settings. |
| CI build/publish workflows on `main` | Red. Connector token cannot write `.github/workflows/*`. Drop-ins in `docs/ci/` and `docs/publish-pages.repaired.yml`. | Owner token with `workflows` scope installs the drop-ins. |
| No APK artifact from CI | Build workflow failing since Dec 16. | Same as above; APK is retained by hand on release v1.7.1 in the meantime. |
| Video hosting for series | None configured. | Emurph rules hosting lane (R2 / VPS / Netlify). |
| Renders | None exist. Gate-0 not run; TSF Gate A held. | Emurph authorization + Gate-0 result. |
| Remote config `iptv_url` | Empty. Default server `http://limited-name.com:80` is a parked page. | Emurph's three provider server URLs (also unblocks Smarters Pro parity check). |
| Keystore history | Residual: GitHub may serve old objects via PR refs/cached views. | Owner review of exposed objects; key already rotated (emurphv2). |
