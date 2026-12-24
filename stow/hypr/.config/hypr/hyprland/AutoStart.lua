-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on
(
	"hyprland.start",
	function() 
		hl.exec_cmd("nm-applet")

		hl.exec_cmd("awww-daemon")
		hl.exec_cmd("sh -c '[ -f ~/.local/state/hypr/last_wallpaper ] && awww img $(cat ~/.local/state/hypr/last_wallpaper)'")

		hl.exec_cmd("wl-paste --type text --watch cliphist store -max-items 50")
		hl.exec_cmd("wl-paste --type image --watch cliphist store -max-items 50")

		hl.exec_cmd("quickshell")
		hl.exec_cmd("swaync")
	end
)
