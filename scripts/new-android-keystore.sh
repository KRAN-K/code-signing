#!/usr/bin/env bash
# Creates ONE permanent Android signing keystore to share across all your apps.
# Usage: ./new-android-keystore.sh <name> [alias]
# Output: <name>.jks (PRIVATE) and <name>.jks.base64.txt (PRIVATE, for the GitHub secret). Never commit them.
set -euo pipefail
NAME="${1:?usage: new-android-keystore.sh <name> [alias]}"
ALIAS="${2:-$(echo "$NAME" | tr '[:upper:]' '[:lower:]')}"
read -rsp "Choose a keystore password (min 6 chars): " PW; echo
keytool -genkeypair -v -keystore "$NAME.jks" -alias "$ALIAS" \
  -keyalg RSA -keysize 4096 -validity 36500 \
  -dname "CN=$NAME" -storepass "$PW" -keypass "$PW"
base64 -w0 "$NAME.jks" > "$NAME.jks.base64.txt" 2>/dev/null || base64 "$NAME.jks" | tr -d '\n' > "$NAME.jks.base64.txt"
echo
echo "Created $NAME.jks (alias: $ALIAS). BACK IT UP OFFLINE - losing it means every app needs a new key."
echo "GitHub secrets to set: ANDROID_KEYSTORE_B64 (contents of $NAME.jks.base64.txt), ANDROID_KEYSTORE_PASSWORD, ANDROID_KEY_ALIAS=$ALIAS"
