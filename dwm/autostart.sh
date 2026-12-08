#!/bin/sh
# ~/.config/dwm/autostart.sh  (real file: ~/dots/config/dwm/autostart.sh)
#
# Started in the background by the dwm session wrapper (modules/dwm.nix).
# Edit freely, NO rebuild needed - just log out and back in.
# Remember: chmod +x this file.

# Wallpaper (change the path to your own image)
feh --bg-fill "$HOME/Pictures/walls/gundam2.jpg" &

# Compositor (config: ~/.config/picom/picom.conf)
picom &

# Notifications
dunst &

# Status bar text (the right-hand side of dwm's bar). Configured in
# suckless/slstatus/config.h
slstatus &

# eww daemon for the control panel (Super+p, or click the bar text).
# The panel window only exists while it is open.
eww daemon &

# Lock the screen before suspend / lid close, and on `loginctl lock-session`.
# slock must come from programs.slock (setuid wrapper), never `sudo slock`.
xss-lock --transfer-sleep-lock -- slock &

# Lock after 10 idle minutes. -detectsleep stops it from misjudging the idle
# time after a suspend. Test any time with: xautolock -locknow
xautolock -time 10 -detectsleep -locker slock &
