-- Autostart --

hl.on("hyprland.start", function()
    hl.exec_cmd("env QT_SCALE_FACTOR=1 qs -c nixshell -n -d")
    hl.exec_cmd("nm-applet --indicator")
end)
