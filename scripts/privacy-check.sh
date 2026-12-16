#!/usr/bin/env bash
# Fails the build if the APK can reach the network or contains a known ad/tracker SDK.
set -euo pipefail
APK="$1"
AAPT2="$(ls -d "$ANDROID_HOME"/build-tools/*/ | sort -V | tail -1)aapt2"

echo "== Permissions in $APK"
PERMS="$("$AAPT2" dump permissions "$APK")"
echo "$PERMS"

BLOCKED_PERMS=(
  android.permission.INTERNET
  com.google.android.gms.permission.AD_ID
  android.permission.ACCESS_ADSERVICES_AD_ID
  android.permission.ACCESS_ADSERVICES_ATTRIBUTION
  android.permission.ACCESS_ADSERVICES_TOPICS
  com.google.android.c2dm.permission.RECEIVE
)
fail=0
for p in "${BLOCKED_PERMS[@]}"; do
  if grep -q "name='$p'" <<<"$PERMS"; then
    echo "::error::Blocked permission found: $p"; fail=1
  fi
done

echo "== Scanning code for ad/tracker SDKs"
TMP="$(mktemp -d)"
unzip -q -o "$APK" 'classes*.dex' -d "$TMP"
BLOCKED_PKGS=(
  Lcom/google/firebase/ Lcom/google/android/gms/ Lcom/google/ads/ Lcom/crashlytics/
  Lcom/facebook/ Lcom/bytedance/ Lcom/pgl/ Lcom/tiktok/ Lio/branch/ Lcom/amplitude/
  Lio/sentry/ Lcom/singular/ Lcom/appsflyer/ Lcom/adjust/ Lcom/mixpanel/ Lcom/inmobi/
  Lcom/vungle/ Lcom/moloco/ Lcom/fyber/ Lcom/applovin/ Lcom/ironsource/ Lcom/unity3d/ads/
  Lio/cloudx/ Lcom/instabridge/ Lcom/iab/omid/ Lcom/stripe/ Lokhttp3/ Lorg/chromium/net/
)
for pkg in "${BLOCKED_PKGS[@]}"; do
  if grep -qaF "$pkg" "$TMP"/classes*.dex; then
    echo "::error::Blocked SDK package found in code: $pkg"; fail=1
  fi
done
rm -rf "$TMP"

if [ "$fail" -ne 0 ]; then
  echo "Privacy check FAILED"; exit 1
fi
echo "Privacy check passed: no network permission, no known ad/tracker SDKs."
