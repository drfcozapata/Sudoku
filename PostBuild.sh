#!/bin/bash
# Post-build: Add CFBundleIconFile to Info.plist
APP_PLIST="${CONFIGURATION_BUILD_DIR}/${PRODUCT_NAME}.app/Contents/Info.plist"

# Check if CFBundleIconFile is already set
existing=$(/usr/libexec/PlistBuddy -c "Print :CFBundleIconFile" "$APP_PLIST" 2>/dev/null)
if [ -z "$existing" ]; then
    /usr/libexec/PlistBuddy -c "Add :CFBundleIconFile string Sudoku" "$APP_PLIST"
    echo "✅ Added CFBundleIconFile = Sudoku to Info.plist"
else
    echo "ℹ️  CFBundleIconFile already set to: $existing"
fi
