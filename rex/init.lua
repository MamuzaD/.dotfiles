-- daniel's rex config
-- ============================

local P = "ctrl+b>"
local popup = require("popup")

-- send a literal ctrl+b by pressing it twice
rex.bind(P .. "ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- reload (rex doesn't watch this file)
rex.bind(P .. "r", "client.config.reload")

-- command palette
rex.bind(P .. "space", "client.palette.toggle")

-- find
rex.bind(P .. "/", "client.find.open")

-- vim-like copy mode
rex.bind(P .. "[", "pane.copy_mode.enter")

-- windows
rex.bind(P .. "c", "client.tab.new")
rex.bind(P .. "n", "client.tab.next")
rex.bind(P .. "p", "client.tab.previous")
rex.bind(P .. ",", "client.tab.rename")
rex.bind(P .. "shift+u", "session.undo_close")
for i = 1, 9 do
	rex.bind(P .. i, "client.tab.goto", { index = i })
end

-- tmux-afterkill
rex.action({
	name = "afterkill",
	title = "Close Tabs After This One",
	run = function()
		local view = rex.session.view({})
		local after = false
		for _, w in ipairs(view.windows) do
			if after then
				rex.session.close_window({ window_id = w.window_id })
			end
			if w.window_id == view.active_window_id then
				after = true
			end
		end
	end,
})
rex.bind(P .. "shift+k", "afterkill")

-- panes
rex.bind(P .. "shift+5", "pane.split", { direction = "right" })
rex.bind(P .. "shift+'", "pane.split", { direction = "down" })
rex.bind(P .. "z", "pane.zoom")
rex.bind(P .. "x", "client.close")

-- vim-like pane switching
rex.bind(P .. "h", "pane.focus.left")
rex.bind(P .. "j", "pane.focus.down")
rex.bind(P .. "k", "pane.focus.up")
rex.bind(P .. "l", "pane.focus.right")

-- sessions
rex.bind(P .. "s", "session.switch")
rex.bind(P .. "shift+4", "session.rename")

-- popups
-- rexionizer
popup("rexionizer", "Rexionizer", 0.65, 0.65, { "rexionizer" }, true)
rex.bind(P .. "f", "rexionizer")
-- rexshuffle
popup("rexshuffle", "Rexshuffle", 0.65, 0.6, { "rexshuffle" }, true)
rex.bind(P .. "m", "rexshuffle")
-- lazygit
popup("lazygit", "Lazygit", 0.9, 0.9, { "lazygit" })
rex.bind(P .. "g", "lazygit")
-- list-keys
popup("list_keys", "List Keys", 0.8, 0.8, { "sh", "-c", "rex keymap | fzf" })
rex.bind(P .. "shift+/", "list_keys")
-- wallpaper
if io.open(os.getenv("HOME") .. "/.local/bin/wallpaper") then
	popup("wallpaper", "Wallpaper", 0.5, 0.45, { "wallpaper" })
	rex.bind(P .. "w", "wallpaper")
end
-- senu
popup("senu_threads", "Senu Threads", 0.65, 0.6, { "senu", "threads", "--live" }, true)
rex.bind(P .. "a", "senu_threads")
popup("senu_vision", "Senu Vision", 0.75, 0.75, { "senu", "vision" }, true)
rex.bind(P .. "u", "senu_vision")

-- menu
-- dotfile
popup("rexdots", "Rexdots", 0.5, 0.45, { "rexdots" })
rex.bind(P .. "d", "rexdots")
