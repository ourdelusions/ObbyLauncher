# Changelog

## 0.1.0
- Started from LineageOS Trebuchet (Launcher3, Android 11) with the standalone non-Quickstep build.
- New app ID `com.ourdelusions.obbylauncher`, app name ObbyLauncher.
- Google feed library removed; no INTERNET permission; unused privileged permissions removed.
- Updated to target Android 15 (API 35): exported flags, Android 14-safe broadcast receivers,
  no duplicate system permission declarations.
- Gradle build modernized (AGP 8.7, Gradle 8.14, Java 17); CI build with privacy check.
- Signed release builds published from GitHub Actions (`release.yml`); signing key kept in Actions secrets.
