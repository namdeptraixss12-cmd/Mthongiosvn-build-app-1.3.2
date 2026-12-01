#!/bin/bash
set -euo pipefail

PROJECT_NAME="Mthongiosvn"
SCHEME_NAME="Mthongiosvn"
BUILD_DIR="build"

echo "[Mthongiosvn Studio] Cleaning previous artifacts..."
rm -rf "$BUILD_DIR" Payload "$PROJECT_NAME.ipa"
mkdir -p "$BUILD_DIR"

echo "[Mthongiosvn Studio] Building $PROJECT_NAME (Release / iphoneos)..."
xcodebuild -project "$PROJECT_NAME.xcodeproj" \
    -scheme "$SCHEME_NAME" \
    -configuration Release \
    -sdk iphoneos \
    -derivedDataPath "$BUILD_DIR/DerivedData" \
    CODE_SIGNING_ALLOWED=NO \
    CODE_SIGNING_REQUIRED=NO \
    CODE_SIGN_IDENTITY="" \
    build

APP_PATH=$(find "$BUILD_DIR/DerivedData" -name "*.app" -type d | head -n 1)
if [ -z "$APP_PATH" ]; then
    echo "[Error] Build succeeded but .app bundle was not found."
    exit 1
fi

mkdir -p Payload
cp -R "$APP_PATH" "Payload/$PROJECT_NAME.app"

if [ -f "Resources/ents.plist" ] && command -v ldid >/dev/null 2>&1; then
    echo "[Mthongiosvn Studio] Signing entitlements with ldid..."
    ldid -SResources/ents.plist "Payload/$PROJECT_NAME.app/$PROJECT_NAME"
fi

zip -qry "$PROJECT_NAME.ipa" Payload
echo "[Mthongiosvn Studio] Build complete: $PROJECT_NAME.ipa"
