# Smarters Pro Parity Check — EMurph TV

Owner: Manus (EMurphTV lead). Opened 2026-12-15.

## Status

**Waiting on Emurph's three server URLs.** No server credentials, playlists, or
provider endpoints are stored in this repository (see Security in README). Fill
them in on the device only; record results here without the credentials.

## Purpose

Emurph watches on Smarters Pro today. This check confirms that EMurph TV (v2.x,
clubTivi engine, package `app.emurph.tv.engine`) covers the same daily-use
features against the same three servers, and lists every gap that remains.

## Test setup

| Item | Value |
|---|---|
| EMurph TV build under test | Release tag: ________ (APK sha256: ________) |
| Server 1 URL / type | ________ (Xtream Codes / M3U — confirm from URL) |
| Server 2 URL / type | ________ |
| Server 3 URL / type | ________ |
| Fire TV device / model | ________ |
| Smarters Pro version compared | ________ |
| Date / tester | ________ |

Procedure: log in to each of the three servers on both apps, walk the matrix
below, and record **Parity**, **Gap**, or **N/A** for each row with a one-line
note. A row is Parity only if the EMurph TV behavior is usable on the Fire TV
remote without the phone or mouse.

## Parity matrix

Reference behavior is what Smarters Pro shows on Emurph's device; EMurph TV
expected behavior is what the v2.x clubTivi build should do. Where the expected
value is "Verify", the feature has not yet been confirmed on the current build.

| # | Area | Smarters Pro (reference) | EMurph TV expected (v2.x) | Result | Note |
|---|---|---|---|---|---|
| 1 | Login — Xtream Codes | URL + user + pass | URL + user + pass accepted | | |
| 2 | Login — M3U URL | Supported | Verify | | |
| 3 | Multiple providers | Multiple playlists | Multi-provider list (clubTivi) | | |
| 4 | Saved users / profiles | Profiles with switch | Multiple saved users + Switch User | | |
| 5 | Expiration display | Plan expiry shown | Expiry shown per user | | |
| 6 | Live TV list | All channels, groups | All channels, provider groups | | |
| 7 | Live playback | Plays on all 3 servers | Plays on all 3 servers | | |
| 8 | EPG | XMLTV / Xtream EPG, now/next | clubTivi EPG (XMLTV, now-playing text) | | |
| 9 | Favorites | Favorites list | Multiple favorite lists | | |
| 10 | Search | Global search | Smart search across providers | | |
| 11 | Movies (VOD) | Categories + playback | Verify catalog + playback | | |
| 12 | Series | Seasons / episodes | Verify catalog + playback | | |
| 13 | Catch-up / timeshift | Supported | Verify | | |
| 14 | Resume / continue watching | Last position | Session persistence (last channel) | | |
| 15 | Multi-audio tracks | Selectable | clubTivi multi-audio (EAC-3, AAC) | | |
| 16 | Subtitles | Selectable | Verify | | |
| 17 | Parental control / PIN | Locked categories | Verify | | |
| 18 | External player handoff | Supported | Verify | | |
| 19 | Stream failover | Auto-retry | clubTivi Smart Channels failover | | |
| 20 | Remote / D-pad | Full remote nav | D-pad focus nav, back key | | |
| 21 | Startup time | First screen time | Splash → favorites → groups | | |
| 22 | Large playlist load | 3 servers combined | Phased loading | | |
| 23 | EMurph Radio | Not in Smarters | Radio card → radio.emurph.com player | | |
| 24 | EMurph branding / dashboard | Not in Smarters | EMurph dashboard, approved artwork | | |

## Exit criteria

1. Every row is filled for all three servers.
2. Every Gap row has a linked GitHub issue or a one-line decision (fix, defer,
   or accepted difference).
3. Results are posted back to the boardroom as the parity-check receipt,
   including the APK tag and sha256 tested.
