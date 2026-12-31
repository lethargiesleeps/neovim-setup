vim.cmd("set expandtab")
vim.cmd("set tabstop=3")
vim.cmd("set softtabstop=3")
vim.cmd("set shiftwidth=3")
vim.opt.number = true
vim.opt.relativenumber = false
-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.keymap.set('n', '<C-q>', ':wqa<CR>', {})

-- #region Themes
-- theme mapping table: key is the nam
_G.themes = {
  catppuccin = "catppuccin",
  cyberdream = "cyberdream",
  everforest = "everforest",
  tokyonight = "tokyonight",
  tokyonight_night = "tokyonight-night",
  tokyonight_storm = "tokyonight-storm",
  tokyonight_day = "tokyonight-day",
  tokyonight_moon = "tokyonight-moon",
}

-- switch theme
local cmd = _G.themes["catppuccin"]
if cmd then
  vim.cmd.colorscheme(cmd)
else
  vim.notify("Unknown theme: " .. cmd, vim.log.levels.WARN)
end

-- keymap to switch theme
vim.keymap.set("n", "<leader>ct", function()
  -- sort table
  local theme_names = vim.tbl_keys(_G.themes)
  table.sort(theme_names)

  -- display 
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
end, { desc = "Switch theme" })
-- #endregion

-- #region LSPServerHandling
-- file assocs
_G.ext_to_ft = {
  lua = "lua", vim = "vim",
  c = "c", h = "c", cpp = "cpp", hpp = "cpp", cc = "cpp", cxx = "cpp",
  js = "javascript", jsx = "javascriptreact", mjs = "javascript", cjs = "javascript",
  ts = "typescript", tsx = "typescriptreact",
  html = "html", htm = "html",
  css = "css",
  cs = "cs",
  py = "python",
  xml = "xml",
  rs = "rust",
  sh = "sh", bash = "bash",
  php = "php", blade = "blade",
  sql = "sql",
  json = "json",
  md = "markdown",
}

-- installed server mappings
_G.ft_to_servers = {
  lua = { "lua_ls" }, vim = { "vimls" },
  c = { "clangd" }, cpp = { "clangd" },
  javascript = { "ts_ls" }, typescript = { "ts_ls" },
  javascriptreact = { "ts_ls" }, typescriptreact = { "ts_ls" },
  html = { "html" }, css = { "cssls" },
  cs = { "csharp_ls" }, python = { "pyright" },
  xml = { "lemminx" }, rust = { "rust_analyzer" },
  sh = { "bashls" }, bash = { "bashls" },
  php = { "intelephense", "laravel_lsp" }, blade = { "laravel_lsp" },
  sql = { "sqlls" }, json = { "jsonls" },
  markdown = { "markdown_oxide" },
}

-- installed servers
_G.all_lsp_servers = {
  "lua_ls", "vimls", "clangd", "ts_ls", "html", "cssls",
  "csharp_ls", "pyright", "lemminx", "rust_analyzer",
  "bashls", "laravel_lsp", "sqlls", "jsonls",
  "intelephense", "markdown_oxide"
}

-- check which servers need to be enabled
local function enable_servers_for_project()
  local root = vim.fn.getcwd()
  local seen_ft = {}
  local skip_dirs = { [".git"] = true, ["node_modules"] = true, ["vendor"] = true,
                      ["dist"] = true, ["build"] = true, [".cache"] = true }

  local function scan(dir)
    local ok, iter = pcall(vim.fs.dir, dir)
    if not ok then return end
    for name, type in iter do
      local path = dir .. "/" .. name
      if type == "directory" then
        if not skip_dirs[name] then scan(path) end
      elseif type == "file" then
        local ext = name:match("%.([^%.]+)$")
        if ext then
          local ft = _G.ext_to_ft[ext:lower()]
          if ft then seen_ft[ft] = true end
        end
      end
    end
  end

  scan(root)

  for ft in pairs(seen_ft) do
    local servers = _G.ft_to_servers[ft]
    if servers then
      for _, name in ipairs(servers) do
        if not vim.lsp.is_enabled(name) then
          vim.lsp.enable(name)
        end
      end
    end
  end
end

enable_servers_for_project()

-- autocmd to actually enable the servers
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    local ft = vim.bo.filetype
    local servers = _G.ft_to_servers[ft]
    if servers then
      for _, name in ipairs(servers) do
        if not vim.lsp.is_enabled(name) then
          vim.lsp.enable(name)
        end
      end
    end
  end,
})

-- does as it says
local function get_enabled_servers()
  local list = {}
  for _, name in ipairs(_G.all_lsp_servers) do
    if vim.lsp.is_enabled(name) then
      table.insert(list, name)
    end
  end
  return list
end

-- does as it says
local function get_disabled_servers()
  local list = {}
  for _, name in ipairs(_G.all_lsp_servers) do
    if not vim.lsp.is_enabled(name) then
      table.insert(list, name)
    end
  end
  return list
end

-- menu to pick server
local function pick_server(servers, prompt)
  if #servers == 0 then
    vim.notify("No servers in list", vim.log.levels.INFO)
    return nil
  end
  table.sort(servers)
  local lines = { prompt }
  for i, name in ipairs(servers) do
    table.insert(lines, string.format("  %d) %s", i, name))
  end
  vim.notify(table.concat(lines, "\n"))
  local input = vim.fn.input(prompt .. " (number or name): ")
  if input:match("^%d+$") then
    return servers[tonumber(input)]
  end
  return input
end

-- runs the menu to enable lsp
vim.keymap.set("n", "<leader>els", function()
  local disabled = get_disabled_servers()
  local name = pick_server(disabled, "Disabled servers")
  if name and vim.tbl_contains(_G.all_lsp_servers, name) then
    vim.lsp.enable(name)
    vim.notify("Enabled: " .. name)
  elseif name then
    vim.notify("Unknown server: " .. name, vim.log.levels.WARN)
  end
end, { desc = "Enable LSP server" })

-- runs the menu to disable lsp
vim.keymap.set("n", "<leader>dls", function()
  local enabled = get_enabled_servers()
  local name = pick_server(enabled, "Enabled servers")
  if name and vim.tbl_contains(_G.all_lsp_servers, name) then
    vim.lsp.enable(name, false)
    vim.notify("Disabled: " .. name)
  elseif name then
    vim.notify("Unknown server: " .. name, vim.log.levels.WARN)
  end
end, { desc = "Disable LSP server" })
-- #endregion

