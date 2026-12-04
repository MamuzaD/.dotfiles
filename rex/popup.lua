-- rex popups (tmux display-popup)
-- popup(name, title, w, h, command, with_client): w and h are fractions of the window
-- with_client passes REX_CLIENT for scripts that drive the app

-- open in the current pane's directory, not ~
local function cwd(ctx)
	local r = rex.block.call("com.superlogical.terminal", "pwd", { block_id = ctx.block_id })
	if r and r.pwd then
		return (r.pwd:gsub("^file://[^/]*", ""))
	end
end

-- client label (ctx.client_id only means something on this config's server)
local function client_label(ctx)
	local r = ctx.client_id and rex.call("client.inspect", { client_id = ctx.client_id })
	return r and r.client and r.client.info and r.client.info.label or ctx.client_id
end

return function(name, title, w, h, command, with_client)
	rex.action({
		name = name,
		title = title,
		category = "Popups",
		run = function(ctx)
			local cmd = command
			-- no label: leave REX_CLIENT unset, the script finds one
			local label = with_client and client_label(ctx)
			if label then
				cmd = { "env", "REX_CLIENT=" .. label, unpack(command) }
			end
			rex.session.new_layer({
				bounds = { (1 - w) / 2, (1 - h) / 2, w, h },
				focus = true,
				layout = rex.layout.block({
					flavor = "com.superlogical.terminal.shell",
					label = title,
					options = { command = cmd, cwd = cwd(ctx) },
				}),
			})
		end,
	})
end
