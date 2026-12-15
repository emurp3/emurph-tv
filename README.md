# EMurph TV

Private Android TV / Amazon Fire TV application for EMurph TV.

## Nightly MVP

The first build includes:

- EMurph-branded TV dashboard
- Master Search
- Xtream Codes profile login
- Multiple saved users and Switch User
- Expiration-date display
- Live TV, Movies, and Series catalog loading
- EMurph Radio playback
- D-pad focus support for Fire TV remotes
- Clear separation between saved profiles and server configuration

## Build

GitHub Actions automatically creates a debug APK after every push to `main` and validates pull requests.

Open **Actions → Build EMurph TV APK → latest run → Artifacts** and download the artifact `EMurph-TV-backend-test`.

That artifact contains `EMurph-TV-Test.apk`, the side-by-side Fire TV test build, suitable for sideload testing on Amazon Fire TV devices. Artifacts are kept for 14 days; re-run the build if the latest run is older than that.

Publishing to the download page is manual and gated: see `.github/workflows/publish-pages.yml` (Fire TV visual validation must pass first).

## Security

Do not commit customer credentials, production signing keys, or private provider endpoints to this repository.
