#!/bin/bash
# Post-build script to embed the app icon
APP_PATH="${CONFIGURATION_BUILD_DIR}/${PRODUCT_NAME}.app"
ICON_SRC="${SRCROOT}/Sudoku.icns"
ICON_DST="${APP_PATH}/Contents/Resources/AppIcon.icns"

if [ -f "$ICON_SRC" ]; then
    mkdir -p "${APP_PATH}/Contents/Resources"
    cp "$ICON_SRC" "$ICON_DST"
    # Update Info.plist to reference the icon
    /usr/libexec/PlistBuddy -c "Set :CFBundleIconFile AppIcon" "$ICON_DST/../../Info.plist" 2>/dev/null || true
    echo "✅ Icon embedded at ${ICON_DST}"
else
    echo "⚠️  Icon not found at ${ICON_SRC}"
fi
