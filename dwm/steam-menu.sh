#!/bin/sh
# Steam quick menu: stands in for the tray right-click menu
choice=$(printf '%s\n' "Library" "Store" "Friends" "Settings" "Big Picture" "Exit Steam" \
  | rofi -dmenu -i -p "Steam")
case "$choice" in
  "Library")     steam steam://open/games ;;
  "Store")       steam steam://store ;;
  "Friends")     steam steam://open/friends ;;
  "Settings")    steam steam://open/settings ;;
  "Big Picture") steam steam://open/bigpicture ;;
  "Exit Steam")  steam -shutdown ;;
esac
