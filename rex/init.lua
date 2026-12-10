-- Rex configuration.

-- cmd+k clears the terminal; the session picker is on shift+cmd+k.
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- WezTerm (~/.config/wezterm/wezterm.lua)
rex.bind("shift+cmd+h", "pane.split", { direction = "right" })
rex.bind("shift+cmd+v", "pane.split", { direction = "down" })
rex.bind("cmd+enter", "client.window.fullscreen.toggle")
