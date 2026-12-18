#!/bin/bash

MODE="$1"
PREFS_FILE="$HOME/.local/share/DBeaverData/workspace6/.metadata/.plugins/org.eclipse.core.runtime/.settings/org.eclipse.e4.ui.css.swt.theme.prefs"

LIGHT_ID="org.eclipse.e4.ui.css.theme.e4_default"
DARK_ID="org.eclipse.e4.ui.css.theme.e4_dark"

case "$MODE" in
    dark)  TARGET_THEME="$DARK_ID" ;;
    light) TARGET_THEME="$LIGHT_ID" ;;
    *)
        echo "Usage: $0 {light|dark}" >&2
        exit 1
        ;;
esac

if [ ! -f "$PREFS_FILE" ]; then
    echo "DBeaver prefs file not found: $PREFS_FILE" >&2
    exit 0
fi

# Update existing themeid= line, or append it if previously deleted
if grep -q '^themeid=' "$PREFS_FILE"; then
    sed -i "s|^themeid=.*|themeid=$TARGET_THEME|" "$PREFS_FILE"
else
    printf 'themeid=%s\n' "$TARGET_THEME" >> "$PREFS_FILE"
fi

echo "DBeaver theme set to $MODE ($TARGET_THEME)"

