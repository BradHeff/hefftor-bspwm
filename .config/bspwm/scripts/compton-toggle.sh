#!/bin/bash
# Toggle the picom compositor (compton was renamed to picom)
if pgrep -x "picom" > /dev/null
then
	killall picom
else
	picom -b --config ~/.config/bspwm/picom.conf
fi
