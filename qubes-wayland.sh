# XXX: $XDG_RUNTIME_DIR not updated on `su` from root console, annoying when testing
if test -S /run/user/$UID/wayland-q; then
	unset DISPLAY
	export WAYLAND_DISPLAY=wayland-q
	export XDG_SESSION_TYPE=wayland SDL_VIDEODRIVER=wayland QT_QPA_PLATFORM=wayland ELECTRON_OZONE_PLATFORM_HINT=wayland
fi
