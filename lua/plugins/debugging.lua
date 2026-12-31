return {
	{
		"rcarriga/nvim-dap-ui",
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	},
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"mxsdev/nvim-dap-vscode-js",
			"mfussenegger/nvim-dap-python",
			"jbyuki/one-small-step-for-vimkind",
		},
		lazy = false,
		config = function()
         local map = vim.keymap.set
         require("vim-keybinds").dap(map)

			local dap, dapui = require("dap"), require("dapui")

			dapui.setup({
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.25 },
							{ id = "breakpoints", size = 0.25 },
							{ id = "stacks", size = 0.25 },
							{ id = "watches", size = 0.25 },
						},
						size = 30,
						position = "right",
					},
					{
						elements = {
							{ id = "repl", size = 0.5 },
							{ id = "console", size = 0.5 },
						},
						size = 10,
						position = "bottom",
					},
				},
			})

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end

			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end

			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end

			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			-- #region DebugAdapterConfigs
			local mason_path = vim.fn.stdpath("data") .. "/mason"
			-- .NET
			dap.adapters.netcoredbg = {
				type = "executable",
				command = vim.fn.stdpath("data") .. "/mason/bin/netcoredbg",
				args = { "--interpreter=vscode" },
			}
			dap.configurations.cs = {
				{
					type = "coreclr",
					request = "launch",
					name = "launch - netcoredbg",
					program = function()
						return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtEntry = true,
				},
			}

			-- BASH
			dap.adapters.bashdb = {
				type = "executable",
				command = mason_path .. "/packages/bash-debug-adapter/bash-debug-adapter",
				name = "bashdb",
			}
			dap.configurations.sh = {
				{
					type = "bashdb",
					request = "launch",
					name = "Launch file",
					showDebugOutput = true,
					pathBashdb = vim.fn.stdpath("data")
						.. "/mason/packages/bash-debug-adapter/extension/bashdb_dir/bashdb",
					pathBashdbLib = vim.fn.stdpath("data") .. "/mason/packages/bash-debug-adapter/extension/bashdb_dir",
					trace = true,
					file = "${file}",
					program = "${file}",
					cwd = "${workspaceFolder}",
					pathCat = "cat",
					pathBash = "/bin/bash",
					pathMkfifo = "mkfifo",
					pathPkill = "pkill",
					args = {},
					argsString = "",
					env = {},
					terminalKind = "integrated",
				},
			}
			dap.configurations.bash = dap.configurations.sh
			dap.configurations.zsh = dap.configurations.sh

			-- C/C++/RUST
			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = { "-i", "dap" },
			}
			-- C
			dap.configurations.c = {
				{
					name = "Launch C (gdb)",
					type = "gdb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtBeginningOfMainSubprogram = true,
				},
			}
			-- C++
			dap.configurations.cpp = {
				{
					name = "Launch C++ (gdb)",
					type = "gdb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtBeginningOfMainSubprogram = true,
				},
			}
			-- Rust
			dap.configurations.rust = {
				{
					name = "Launch Rust (gdb)",
					type = "gdb",
					request = "launch",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtBeginningOfMainSubprogram = true,
				},
			}

			-- GD Script
			dap.adapters.godot = {
				type = "server",
				host = "127.0.0.1",
				port = 6006,
			}

			-- JS/TS/REACT
			local js_debug_path = mason_path .. "/packages/js-debug-adapter/js-debug/src/dapDebugServer.js"
			dap.adapters["pwa-node"] = {
				type = "server",
				host = "127.0.0.1",
				port = "${port}",
				executable = {
					command = "node",
					args = { js_debug_path, "${port}" },
				},
			}
			dap.adapters["pwa-chrome"] = {
				type = "server",
				host = "127.0.0.1",
				port = "${port}",
				executable = {
					command = "node",
					args = { js_debug_path, "${port}" },
				},
			}

			local js_configs = {
				{
					type = "pwa-node",
					request = "launch",
					name = "Launch current file (Node)",
					program = "${file}",
					cwd = "${workspaceFolder}",
					sourceMaps = true,
					skipFiles = { "<node_internals>/**", "**/node_modules/**" },
				},
				{
					type = "pwa-node",
					request = "attach",
					name = "Attach to Node process",
					processId = require("dap.utils").pick_process,
					cwd = "${workspaceFolder}",
					sourceMaps = true,
					skipFiles = { "<node_internals>/**", "**/node_modules/**" },
				},
			}

			local react_configs = {
				{
					type = "pwa-chrome",
					request = "launch",
					name = "Launch Chrome (React)",
					url = "http://localhost:3000",
					webRoot = "${workspaceFolder}",
					sourceMaps = true,
					console = "integratedTerminal",
					skipFiles = { "<node_internals>/**", "**/node_modules/**" },
					smartStep = true,
				},
			}

			dap.configurations.javascript = js_configs
			dap.configurations.typescript = js_configs
			dap.configurations.json = js_configs
			dap.configurations.javascriptreact = react_configs
			dap.configurations.typescriptreact = react_configs

			-- PHP
			local php_debug_path = mason_path .. "/packages/php-debug-adapter/extension/out/phpDebug.js"
			dap.adapters.php = {
				type = "executable",
				command = "node",
				args = { php_debug_path },
			}
			dap.configurations.php = {
				{
					type = "php",
					request = "launch",
					name = "Listen for Xdebug",
					port = 9003,
					pathMappings = {
						["/var/www/html"] = "${workspaceFolder}",
					},
					xdebugSettings = {
						max_data = 0,
						show_hidden = 1,
						max_children = 100,
						max_depth = 3,
					},
				},
			}

			-- PYTHON
			require("dap-python").setup(vim.fn.expand("~/.virtualenvs/debugpy/bin/python"))

			-- NEOVIM LUA
			dap.adapters.nlua = function(callback, config)
				callback({ type = "server", host = config.host or "127.0.0.1", port = config.port or 8086 })
			end
			dap.configurations.lua = {
				{
					type = "nlua",
					request = "attach",
					name = "Attach to running Neovim instance",
				},
			}

			-- #endregion
		end,
	},
}
