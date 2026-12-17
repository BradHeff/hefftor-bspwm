#!/bin/bash

function run {
  if ! pgrep $1 ;
  then
    $@&
  fi
}

#Find out your monitor name with xrandr or arandr (save and you get this line)
#xrandr --output VGA-1 --primary --mode 1360x768 --pos 0x0 --rotate normal
#xrandr --output DP2 --primary --mode 1920x1080 --rate 60.00 --output LVDS1 --off &
#xrandr --output LVDS1 --mode 1366x768 --output DP3 --mode 1920x1080 --right-of LVDS1
#xrandr --output HDMI2 --mode 1920x1080 --pos 1920x0 --rotate normal --output HDMI1 --primary --mode 1920x1080 --pos 0x0 --rotate normal --output VIRTUAL1 --off

# Create ~/Documents, ~/Downloads, ~/Music etc. (and user-dirs.dirs) on first login
command -v xdg-user-dirs-update >/dev/null && xdg-user-dirs-update

$HOME/.config/polybar/launch.sh &

#change your keyboard if you need it
#setxkbmap -layout be

#Some ways to set your wallpaper besides variety or nitrogen
#feh --bg-scale ~/.config/bspwm/wall.png &
# Restore the wallpaper the user last set (feh and the TWM Wallpaper Changer
# save it in ~/.fehbg); fall back to the HefftorLinux default.
# A broken ~/.fehbg (empty or zero-filled after a crash) leaves a black
# desktop, so only trust it when it is a script that calls feh.
if [ -x "$HOME/.fehbg" ] && grep -q 'feh' "$HOME/.fehbg" 2>/dev/null && "$HOME/.fehbg"; then
  :
else
  feh --bg-fill /usr/share/backgrounds/hefftorlinux_4k/stary-night.jpg &
fi
#feh --randomize --bg-fill ~/Képek/*
#feh --randomize --bg-fill ~/Dropbox/Apps/Desktoppr/*
command -v wal >/dev/null && wal -nRe -a 90 &  # -e: pywal16 would run "bspc wm -r" and loop autostart

xsetroot -cursor_name left_ptr &
run sxhkd -c ~/.config/bspwm/sxhkd/sxhkdrc &
# Clipboard history for Super + Z
command -v greenclip >/dev/null && run greenclip daemon &
[ -f $HOME/.config/autostart/hefftor-welcome-app.desktop ] && dex $HOME/.config/autostart/hefftor-welcome-app.desktop

run conky -c ~/.conkyrc &
# run conky -c ~/.conkyrc_helper &
command -v glava >/dev/null && run glava &
run mpd &
# run variety &
run nm-applet &
command -v pamac-tray >/dev/null && run pamac-tray &
run xfce4-power-manager &
numlockx on &
run blueman-applet &
run dunst &
run urxvt -name 'Scratchpad' -e ~/.local/bin/scratch &
# GLX leaves windows blank in VMs without 3D acceleration; use xrender there.
# xrender's damage tracking misses updates in VMs (scrolling terminals turn
# see-through until the next full redraw), so repaint the whole screen there.
if systemd-detect-virt --vm --quiet; then
  picom --config $HOME/.config/bspwm/picom.conf --backend xrender --no-use-damage &
else
  picom --config $HOME/.config/bspwm/picom.conf &
fi
/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &

# Live ISO: don't blank the screen during a long install. Run after
# xfce4-power-manager has started, since it turns DPMS back on.
[ -d /run/archiso ] && (sleep 8; xset s off -dpms) &
# /usr/lib/xfce4/notifyd/xfce4-notifyd &
#nitrogen --restore &
#run caffeine &
#run vivaldi-stable &
#run firefox &
#run thunar &
#run dropbox &
#run insync start &
#run discord &
#run spotify &
#run atom &
