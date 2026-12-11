#!/bin/bash
# Toggle the picom compositor (compton was renamed to picom)
if pgrep -x "picom" > /dev/null
then
	killall picom
elif systemd-detect-virt --vm --quiet; then
	# Same as autostart.sh: GLX leaves windows blank in VMs without 3D acceleration
	picom -b --config ~/.config/bspwm/picom.conf --backend xrender
else
	picom -b --config ~/.config/bspwm/picom.conf
fi
