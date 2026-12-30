# Adding Themes
1. In `./lua/plugins/themes.lua`, add the theme to the `return` statement.
2. In `./lua/vim-options.lua`, add a key to the `_G.themes table`, the value should match what is provided by the theme.
3. Themes can be found [here](https://neovimcraft.com/?search=tag%3Acolorscheme)

# Adding Language Servers
1. In `./lua/plugins/lsp-config.lua`, add the name of the Language Server to the `ensure_installed` array.
For available servers view [to this list](https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md)
2. In the same `.lua` file, in the `nvim-lspconfig` config function add the following: `vim.lsp.config('<lsp_name>, {<options>}`.
3. In `./lua/vim-options.lua`, in the `_G.ext_to_ft ` table, add an entry for whatever new file extension should be covered by the language server. The key should be the file extension (js, cpp, py, etc...), the value should be the name of the language server that will cover it.
4. In the same file, in `_G.ft_to_servers `, add an entry for the new Language Server, the key should be the full name of the file type to be covered, the value is the name of the Language Server wrapped in `{...}`. Example: `markdown = { "markdown_oxide" },`
5. Still in the samle file, add the Language Server name to `_G.all_lsp_servers` as a string.
6. In the function `enable_servers_for_project()`, if needed or desired, add the name of the directories to be ignoried in the `local skip_dirs = {...}` table.
7. If needed, navigate to `./lua/plugins/completions.lua`. In the `config` function for `nvim-cmp`, underthe global `vim.lsp.config` (there is a comment where to insert...) add any additional `vim.lsp.config` functions as needed, the first argument should be the name of the Language Server.




