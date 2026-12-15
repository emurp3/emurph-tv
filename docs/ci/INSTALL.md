# CI build repairs (install with one command)

The Manus GitHub App cannot push `.github/workflows/*` (no `workflows` permission), so the repaired
workflows live here as drop-in copies. Install from a clone with push rights:

```bash
cp docs/ci/build-apk.yml .github/workflows/build-apk.yml
cp docs/ci/build-clubtivi-emurph.yml .github/workflows/build-clubtivi-emurph.yml
git add .github/workflows && git commit -m "CI: fix sdkmanager 'tools' + pin Java 21" && git push
```

| Workflow | Failure on main (2026-12-15) | Fix |
|---|---|---|
| Build EMurph TV APK | `android-actions/setup-android@v3` installs its default `tools platform-tools`; cmdline-tools 16 dropped `tools` -> "Failed to find package 'tools'" | `packages: 'platform-tools'` |
| Build EMurph TV clubTivi Engine | Runner JDK 25.0.5 vs Gradle 8.14 -> `assembleRelease` "What went wrong: 25.0.5.1" | `actions/setup-java@v4` temurin 21 + `flutter config --jdk-dir "$JAVA_HOME"` |

Apply together with the publish-workflow repair (`docs/publish-pages.repaired.yml`, PR #8).
