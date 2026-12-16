# Releasing

1. Bump `versionCode` / `versionName` in `app/build.gradle` and add a `## x.y.z` section to `CHANGELOG.md`.
2. Push a tag `vX.Y.Z` (or run the **Release** workflow manually with that tag).
3. The workflow builds, signs, verifies, privacy-checks, and publishes the APK to GitHub Releases.

Required Actions secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`.
Never commit the keystore or its password.
