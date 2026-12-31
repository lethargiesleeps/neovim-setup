# Plugins List

## Core / Plugin Manager

- **lazy.nvim** — Modern plugin manager for Neovim; handles installing, updating, and lazy-loading plugins.

## LSP & Completion

- **nvim-lspconfig** — Configurations for Neovim's built-in LSP client.
- **mason.nvim** — Portable package manager for Neovim; installs LSP servers, DAP servers, linters, and formatters.
- **mason-lspconfig.nvim** — Bridge between `mason.nvim` and `nvim-lspconfig` for easier LSP server setup.
- **nvim-cmp** — Completion engine (autocompletion plugin).
- **cmp-nvim-lsp** — `nvim-cmp` source for LSP completions.
- **cmp_luasnip** — `nvim-cmp` source for LuaSnip snippet completions.
- **LuaSnip** — Snippet engine for Neovim.
- **friendly-snippets** — Collection of ready-to-use snippets for many languages.
- **nvim-autopairs** — Automatically inserts closing brackets, quotes, etc.

## Formatting & Linting

- **none-ls.nvim** — Neovim LSP-based framework for running formatters and linters (a maintained fork of `null-ls`).
- **none-ls-extras.nvim** — Extra sources for `none-ls.nvim`.

## Debugging (DAP)

- **nvim-dap** — Debug Adapter Protocol client for Neovim.
- **nvim-dap-ui** — UI for `nvim-dap` (scopes, breakpoints, stacks, watches).
- **nvim-dap-python** — Python debugging support for `nvim-dap`.
- **nvim-dap-vscode-js** — JavaScript/TypeScript debugging adapter for `nvim-dap` (based on VS Code's debug adapter).
- **one-small-step-for-vimkind** — Debug adapter for debugging Neovim Lua code (used with `nvim-dap`).
- **nvim-nio** — Async I/O library used by `nvim-dap`.

## Telescope (Fuzzy Finder)

- **telescope.nvim** — Highly extendable fuzzy finder over lists (files, buffers, grep, etc.).
- **telescope-fzf-native.nvim** — Native FZF sorter for `telescope.nvim` (faster sorting).
- **telescope-ui-select.nvim** — Replaces Neovim's `vim.ui.select` with Telescope's picker.

## File Explorer

- **neo-tree.nvim** — File system and buffer explorer sidebar for Neovim.
- **nui.nvim** — UI component library used by `neo-tree.nvim` (and others).
- **plenary.nvim** — Lua utility library used by many plugins (required by `neo-tree`, `telescope`, etc.).

## UI / Appearance

- **lualine.nvim** — Fast, customizable statusline for Neovim.
- **alpha-nvim** — Configurable start screen (dashboard) for Neovim.
- **nvim-web-devicons** — Filetype icons (used by `lualine`, `neo-tree`, `telescope`, etc.).
- **nvim-treesitter** — Tree-sitter parser integration for better syntax highlighting and code understanding.

## Colorschemes / Themes

- **catppuccin** — Soothing pastel theme for Neovim.
- **cyberdream.nvim** — Cyberpunk-inspired theme for Neovim.
- **everforest** — Comfortable green-based theme for Neovim.
- **tokyonight.nvim** — Dark theme inspired by Tokyo Night.
