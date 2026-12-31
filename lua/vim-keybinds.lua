local M = {}

M.lsp = function(map)
	map("n", "<Leader>hov", vim.lsp.buf.hover, {})
	map("n", "<Leader>def", vim.lsp.buf.definition, { desc = "Moves cursor to definition of highlighted item."})
	map({ "n", "v" }, "<Leader>ca", vim.lsp.buf.code_action, { desc = "Opens the code actions window."})
end

M.none_ls = function(map)
	map("n", "<Leader>for", vim.lsp.buf.format, {desc = "Formats the file."})
end

M.dap = function(map)
	map("n", "<Leader>dbt", function()
		require("dap").toggle_breakpoint()
	end, {desc = "Toggle a breakpoint."})
	map("n", "<Leader>dbg", function()
		require("dap").continue()
	end, {desc = "Continue the program execution or open the debugger."})
	map("n", "<Leader>dbo", function()
		require("dap").step_over()
	end, {desc = "Step over the current breakpoint."})
	map("n", "<Leader>dbi", function()
		require("dap").step_into()
	end, {desc = "Step into the function."})
	map("n", "<Leader>dbu", function()
		require("dap").step_out()
	end, {desc = "Step out of current breakpoint and continue execution"})
	map("n", "<Leader>dbr", function()
		require("dap").step_restart()
	end, {desc = "Restart the debugging process."})

	map("n", "<Leader>osv", function()
		require("osv").launch({ port = 8086 })
	end, { desc = "Launch osv debug server." })
end

M.telescope = function(map, builtin)
	map("n", "<Leader>tsf", builtin.find_files, { desc = "Open file finder window" })
	map("n", "<Leader>tsg", builtin.live_grep, { desc = "Open grep window" })
end

M.neotree = function(map)
	map("n", "<Leader>ntl", ":Neotree filesystem reveal left<CR>", { desc = "Open filesystem to the left." })
	map("n", "<Leader>ntr", ":Neotree filesystem reveal right<CR>", { desc = "Open filesystem to the right." })
	map("n", "<Leader>ntt", ":Neotree filesystem reveal top<CR>", { desc = "Open filesystem to the top." })
	map("n", "<Leader>ntb", ":Neotree filesystem reveal bottom<CR>", { desc = "Open filesystem to the bottom." })
	map("n", "<Leader>ntf", ":Neotree filesystem reveal float<CR>", { desc = "Open filesystem as floating window." })
	map("n", "<Leader>ntc",":Neotree filesystem reveal current<CR>",{ desc = "Open filesystem within current window." })
end

M.general = function(map)
	map("n", "<C-s>", ":w<CR>", { desc = "Write" })
	map("n", "<C-q>", ":wqa<CR>", { desc = "Write, quit, exit" })
   map("n", '<C-c>', '"+y$', { desc = "Copy in normal mode."})
   map("v", '<C-c>', '"+y', { desc = "Copy in visual mode."})
   map("n", '<C-x>', '"+d$', { desc = "Cut in normal mode."})
   map("v", '<C-x>', '"+d', { desc = "Cut in visual mode."})
   map({'n', 'v'}, '<C-v>', '"+p', { desc = "Paste from system clipboard." })
   map('n', '<C-z>', 'u', { desc = "Undo, normal mode."})
   map('i', '<C-z>', '<C-o>u', { desc = "Undo, insert mode."})
   map('n', '<C-y>', '<C-r>', { desc = "Redo, normal mode."})
   map('i', '<C-y>', '<C-o><c-r>', { desc = "Redo, insert mode."})


	map("n", "<Leader>els", function()
		local disabled = get_disabled_servers()
		local name = pick_server(disabled, "Disabled servers")
		if name and vim.tbl_contains(_G.all_lsp_servers, name) then
			vim.lsp.enable(name)
			vim.notify("Enabled: " .. name)
		elseif name then
			vim.notify("Unknown server: " .. name, vim.log.levels.WARN)
		end
	end, { desc = "Enable LSP server" })

	map("n", "<Leader>dls", function()
		local enabled = get_enabled_servers()
		local name = pick_server(enabled, "Enabled servers")
		if name and vim.tbl_contains(_G.all_lsp_servers, name) then
			vim.lsp.enable(name, false)
			vim.notify("Disabled: " .. name)
		elseif name then
			vim.notify("Unknown server: " .. name, vim.log.levels.WARN)
		end
	end, { desc = "Disable LSP server" })

	map("n", "<Leader>ct", function()
		local theme_names = vim.tbl_keys(_G.themes)
		table.sort(theme_names)

		local lines = { "Available themes:" }
		for i, name in ipairs(theme_names) do
			table.insert(lines, string.format("  %d) %s", i, name))
		end
		vim.notify(table.concat(lines, "\n"))

		local input = vim.fn.input("Theme (number or name): ")

		local selected
		if input:match("^%d+$") then
			selected = theme_names[tonumber(input)]
		else
			selected = input
		end

		local cmd = selected and _G.themes[selected]
		if cmd then
			vim.cmd.colorscheme(cmd)
			vim.notify("Applied theme: " .. selected)
		else
			vim.notify("Unknown theme: " .. input, vim.log.levels.WARN)
		end
	end, { desc = "Change theme" })
end

return M
