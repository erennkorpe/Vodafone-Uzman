#!/bin/bash
set -euo pipefail

PROJECT="VodafoneUzman.xcodeproj"
SCHEME="VodafoneUzman"
ARCHIVE_PATH="$PWD/build/VodafoneUzman.xcarchive"
EXPORT_PATH="$PWD/build/export"
EXPORT_OPTIONS="${EXPORT_OPTIONS:-CloudBuild/ExportOptions-Development.plist}"

: "${APPLE_TEAM_ID:?APPLE_TEAM_ID ortam değişkenini Apple Developer Team ID ile ayarlayın.}"

xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath "$ARCHIVE_PATH" \
  DEVELOPMENT_TEAM="$APPLE_TEAM_ID" \
  CODE_SIGN_STYLE=Automatic \
  -allowProvisioningUpdates \
  clean archive

xcodebuild \
  -exportArchive \
  -archivePath "$ARCHIVE_PATH" \
  -exportPath "$EXPORT_PATH" \
  -exportOptionsPlist "$EXPORT_OPTIONS" \
  -allowProvisioningUpdates

echo "IPA: $EXPORT_PATH"
