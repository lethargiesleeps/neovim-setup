return {
   { 
      'mason-org/mason.nvim', 
      opts = {},
      config = function()
         require("mason").setup()
      end
   },
   {
      'mason-org/mason-lspconfig.nvim',
      opts = {},
      dependencies = {
         { 'mason-org/mason.nvim', opts = {} },
         'neovim/nvim-lspconfig'
      },
      config = function()
         require("mason-lspconfig").setup({
            ensure_installed = {
               "lua_ls", "vimls", "clangd",
               "ts_ls", "html", "cssls",
               "csharp_ls", "pyright", "lemminx",
               "rust_analyzer", "bashls", "laravel_lsp",
               "sqlls", "jsonls", "intelephense", "markdown_oxide"
            },
            automatic_enable = false
         })
      end
   },
   {
      'neovim/nvim-lspconfig',
      config = function()
      
         vim.lsp.config('lua_ls', {})
         vim.lsp.config('vimls', {})
         vim.lsp.config('pyright', {})
         vim.lsp.config('lemminx', {})
         vim.lsp.config('rust_analyzer', {})
         vim.lsp.config('bashls', {})
         vim.lsp.config('sqlls', {})
         vim.lsp.config('jsonls', {})
         vim.lsp.config('markdown_oxide', {})
         vim.lsp.config('intelephense', {
            settings = {
               intelephense = {
                  telemetry = { enabled = false },
               },
            },
         })

         -- PHP / Laravel (only activates in projects with artisan file)
         vim.lsp.config('laravel_lsp', {
            cmd = { 'laravel-lsp' },
            filetypes = { 'php', 'blade' },
            root_dir = function(bufnr, on_dir)
               local root = vim.fs.root(bufnr, 'artisan')
                  if root then
                     on_dir(root)
                  end
            end,
         })
         vim.keymap.set('n', '<leader>k', vim.lsp.buf.hover, {})
         vim.keymap.set('n', '<leader>gd', vim.lsp.buf.definition, {})
         vim.keymap.set({'n', 'v'}, '<leader>ca', vim.lsp.buf.code_action, {})
      end
   }
}

-- COMMANDS
-- :LspInfo - shows status of active and configure language servers
-- :lsp enable [<config_name>] start the requested server
-- :lsp disable [<config_name>] stop the requested server
-- :lsp restart [<client_name>] restarts the client
--
-- :LspInstall - install a sever
-- :LspUninstall - remove a server
--
-- :Mason
-- :MasonUpdate
-- :MasonInstall <package>
-- :MasonUninstall <package>
-- :MasonUninstallAll
--
