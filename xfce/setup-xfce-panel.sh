#!/usr/bin/env bash
set -euo pipefail

# 1. Reset existing xfce4-panel config for a clean, deterministic state
xfconf-query -c xfce4-panel -p / -r -R || true

# 2. Panel registry & global appearance
xfconf-query -c xfce4-panel -p /configver -n -t int -s 2
xfconf-query -c xfce4-panel -p /panels -n -a -t int -s 1
xfconf-query -c xfce4-panel -p /panels/dark-mode -n -t bool -s true

# 3. Panel-1 geometry & behavior (bottom edge, 26px height, 100% width)
xfconf-query -c xfce4-panel -p /panels/panel-1/background-style -n -t uint -s 0
xfconf-query -c xfce4-panel -p /panels/panel-1/border-width -n -t uint -s 0
xfconf-query -c xfce4-panel -p /panels/panel-1/enter-opacity -n -t uint -s 100
xfconf-query -c xfce4-panel -p /panels/panel-1/icon-size -n -t uint -s 16
xfconf-query -c xfce4-panel -p /panels/panel-1/leave-opacity -n -t uint -s 100
xfconf-query -c xfce4-panel -p /panels/panel-1/length -n -t double -s 100.0
xfconf-query -c xfce4-panel -p /panels/panel-1/mode -n -t uint -s 0
xfconf-query -c xfce4-panel -p /panels/panel-1/nrows -n -t uint -s 1
xfconf-query -c xfce4-panel -p /panels/panel-1/position -n -t string -s "p=10;x=0;y=0"
xfconf-query -c xfce4-panel -p /panels/panel-1/position-locked -n -t bool -s true
xfconf-query -c xfce4-panel -p /panels/panel-1/size -n -t uint -s 26

# 4. Left-to-right plugin layout order
xfconf-query -c xfce4-panel -p /panels/panel-1/plugin-ids -n -a \
  -t int -s 45 \
  -t int -s 46 \
  -t int -s 34 \
  -t int -s 1 \
  -t int -s 25 \
  -t int -s 8 \
  -t int -s 2 \
  -t int -s 35 \
  -t int -s 5 \
  -t int -s 3

# 5. Plugin definitions & settings

# [45] Whisker Menu
xfconf-query -c xfce4-panel -p /plugins/plugin-45 -n -t string -s "whiskermenu"

# [46] Window Buttons (Tasklist)
xfconf-query -c xfce4-panel -p /plugins/plugin-46 -n -t string -s "tasklist"

# [34] Transparent Expanding Separator (pushes right-side widgets to the right)
xfconf-query -c xfce4-panel -p /plugins/plugin-34 -n -t string -s "separator"
xfconf-query -c xfce4-panel -p /plugins/plugin-34/expand -n -t bool -s true
xfconf-query -c xfce4-panel -p /plugins/plugin-34/style -n -t uint -s 0

# [1] Battery Monitor (reads ~/.config/xfce4/panel/battery-1.rc)
xfconf-query -c xfce4-panel -p /plugins/plugin-1 -n -t string -s "battery"

# [25] CPU Graph
xfconf-query -c xfce4-panel -p /plugins/plugin-25 -n -t string -s "cpugraph"
xfconf-query -c xfce4-panel -p /plugins/plugin-25/background -n -a -t double -s 1.0 -t double -s 1.0 -t double -s 1.0 -t double -s 0.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/bars -n -t int -s 1
xfconf-query -c xfce4-panel -p /plugins/plugin-25/border -n -t int -s 1
xfconf-query -c xfce4-panel -p /plugins/plugin-25/color-mode -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/command -n -t string -s ""
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-1 -n -a -t double -s 0.0 -t double -s 1.0 -t double -s 0.0 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-2 -n -a -t double -s 1.0 -t double -s 0.0 -t double -s 0.0 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-3 -n -a -t double -s 0.0 -t double -s 0.0 -t double -s 1.0 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-iowait -n -a -t double -s 0.2 -t double -s 0.9 -t double -s 0.4 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-nice -n -a -t double -s 0.9 -t double -s 0.8 -t double -s 0.2 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-system -n -a -t double -s 0.9 -t double -s 0.1 -t double -s 0.1 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/foreground-user -n -a -t double -s 0.1 -t double -s 0.4 -t double -s 0.9 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/frame -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/in-terminal -n -t int -s 1
xfconf-query -c xfce4-panel -p /plugins/plugin-25/load-threshold -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/mode -n -t int -s 1
xfconf-query -c xfce4-panel -p /plugins/plugin-25/per-core -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/per-core-spacing -n -t int -s 1
xfconf-query -c xfce4-panel -p /plugins/plugin-25/size -n -t int -s 16
xfconf-query -c xfce4-panel -p /plugins/plugin-25/smt-issues -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/smt-issues-color -n -a -t double -s 0.9 -t double -s 0.0 -t double -s 0.0 -t double -s 1.0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/smt-stats -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/startup-notification -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/time-scale -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/tracked-core -n -t int -s 0
xfconf-query -c xfce4-panel -p /plugins/plugin-25/update-interval -n -t int -s 1

# [8] Local Clock (Digital)
xfconf-query -c xfce4-panel -p /plugins/plugin-8 -n -t string -s "clock"
xfconf-query -c xfce4-panel -p /plugins/plugin-8/mode -n -t uint -s 2

# [2] UTC Clock (Etc/GMT0)
xfconf-query -c xfce4-panel -p /plugins/plugin-2 -n -t string -s "clock"
xfconf-query -c xfce4-panel -p /plugins/plugin-2/digital-time-format -n -t string -s "%T"
xfconf-query -c xfce4-panel -p /plugins/plugin-2/timezone -n -t string -s "Etc/GMT0"

# [35] Workspace Switcher (Pager)
xfconf-query -c xfce4-panel -p /plugins/plugin-35 -n -t string -s "pager"
xfconf-query -c xfce4-panel -p /plugins/plugin-35/miniature-view -n -t bool -s false
xfconf-query -c xfce4-panel -p /plugins/plugin-35/rows -n -t uint -s 1

# [5] Status Tray Plugin
xfconf-query -c xfce4-panel -p /plugins/plugin-5 -n -t string -s "systray"

# [3] PulseAudio Volume Control
xfconf-query -c xfce4-panel -p /plugins/plugin-3 -n -t string -s "pulseaudio"
xfconf-query -c xfce4-panel -p /plugins/plugin-3/enable-keyboard-shortcuts -n -t bool -s true
xfconf-query -c xfce4-panel -p /plugins/plugin-3/known-players -n -t string -s "Brave;vlc"

# Clipman global settings
xfconf-query -c xfce4-panel -p /plugins/clipman/settings/add-primary-clipboard -n -t bool -s false
xfconf-query -c xfce4-panel -p /plugins/clipman/tweaks/never-confirm-history-clear -n -t bool -s false

# 6. Restart the panel so all settings and battery-1.rc take effect immediately
xfce4-panel -r

