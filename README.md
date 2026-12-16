# ObbyLauncher

A privacy-first Android home screen launcher, built on AOSP Launcher3 (LineageOS Trebuchet, Android 11 base).

## Privacy

- **No internet permission.** The app can't send data anywhere.
- **No ads, analytics, crash reporters, or Google Play Services.**
- Every CI build runs `scripts/privacy-check.sh`, which fails the build if the APK asks for
  network/ad-ID permissions or contains a known ad or tracker SDK.

## Roadmap

| Version | Features |
|---|---|
| 0.1.0 | Clean Launcher3 base that builds and installs: no network, no trackers, privacy check in CI |
| 0.2.0 | Grid and layout control: rows/columns, icon and label size, dock |
| 0.3.0 | Icon packs (Lineage base already includes basic support) and themes |
| 0.4.0 | Gestures; hidden apps (Lineage base already includes a hidden/protected apps screen) |
| 0.5.0 | Drawer tabs and folders, sorting, backup and restore |
| Later | Remaining Nova-style features |

## Building

Builds run on GitHub Actions (`.github/workflows/build.yml`). Locally: `./gradlew :app:assembleDebug` (JDK 17, Android SDK 35).

## License

Apache License 2.0. Based on the Android Open Source Project's Launcher3 and LineageOS's Trebuchet. See `NOTICE`.
