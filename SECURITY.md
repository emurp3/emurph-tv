# Security

## Release signing

Release APKs are signed with a key that is **not stored in this repository**. Builds read signing
material from environment variables (`EMURPH_STORE_FILE`, `EMURPH_STORE_PASSWORD`,
`EMURPH_KEY_ALIAS`, `EMURPH_KEY_PASSWORD`) or an untracked `keystore.properties` file. Without them
the release variant builds unsigned; debug builds are unaffected.

The signing keystore and its credentials are kept in the private repository
`emurp3/emurph-tv-signing` (owner access only).

## Keystore password rotation — Dec 16, 2026

Earlier versions of `app/build.gradle` contained the release keystore passwords in plain text in
this public repository. On Dec 16, 2026, under Emurph's order:

- A new RSA-4096 release key (`emurphv2`, valid to 2056) was generated; its certificate SHA-256 is
  `5D:3A:AC:CF:7E:EB:50:5C:27:6F:45:58:6A:98:63:67:A3:3E:D1:61:B7:BD:BC:A9:B4:7D:DE:69:6F:84:6A:32`.
- The old plaintext passwords are retired. The old keystore (`emurph-release.jks`) was never
  committed to this repository; treat any copy of it as compromised and do not sign with it.
- The plaintext values were removed from `app/build.gradle` and scrubbed from the history of every
  branch and tag.
- Because the signing key changed, APKs signed with the old key cannot be updated in place; devices
  holding an older install must uninstall it once before installing a build signed with the new key.

GitHub may still serve old commit objects through cached views (for example pull-request refs) until
they are purged; the repository owner can request that purge from GitHub Support.

## Reporting

Report suspected secret exposure to Emurph directly. Do not open a public issue that contains
credentials.
