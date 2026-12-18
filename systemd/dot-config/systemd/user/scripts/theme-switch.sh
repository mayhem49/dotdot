#!/bin/bash

# Configuration: Set your preferred theme names here
# Use 'xfconf-query -c xsettings -p /Net/ThemeName' to see your current one
LIGHT_THEME="Matcha-light-sea"
DARK_THEME="Matcha-dark-sea"


SCRIPT_DIR="$(dirname "$(realpath "${BASH_SOURCE[0]}")")"


#LIGHT_ICONS="Papirus-Light"
#DARK_ICONS="Papirus-Dark"
# base Papirus is better for always dark panel, which I prefer
LIGHT_ICONS="Papirus"
DARK_ICONS="Papirus"

HOUR=$(date +%H)

# Logic: Dark from 7 PM (19) to 7 AM (07)
if [ "$HOUR" -ge 19 ] || [ "$HOUR" -lt 07 ]; then
    # Set Dark GTK Theme
    xfconf-query -c xsettings -p /Net/ThemeName -s "$DARK_THEME"
    # Set Dark Icons
    xfconf-query -c xsettings -p /Net/IconThemeName -s "$DARK_ICONS"
      # Set DBeaver Theme (takes effect on next DBeaver restart)
    "$SCRIPT_DIR/dbeaver-theme-switch.sh" dark
    echo "XFCE switched to Dark Mode ($DARK_THEME) at $HOUR:00"
    notify-send -t 3000 "🌙 Dark Mode Activated"
else
    # Set Light GTK Theme
    xfconf-query -c xsettings -p /Net/ThemeName -s "$LIGHT_THEME"
    # Set Light Icons
    xfconf-query -c xsettings -p /Net/IconThemeName -s "$LIGHT_ICONS"

    # DBeaver light mode breaks on dark GTK (inherits dark canvas);
    # can fix with GTK_THEME=Matcha-light-sea on .desktop file of dbeaver if needed.
    # Set DBeaver Theme (takes effect on next DBeaver restart)
    "$SCRIPT_DIR/dbeaver-theme-switch.sh" light
    echo "XFCE switched to Light Mode ($LIGHT_THEME) at $HOUR:00"
    notify-send -t 3000 "☀️ Light Mode Activated"
fi
