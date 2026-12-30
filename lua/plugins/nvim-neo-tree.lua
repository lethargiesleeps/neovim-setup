return {
  -- Use command :Neotree filesystem reveal left/right
  -- Handy Shortcuts:
  --  Ctrl + L open file system left
  --  Ctrl + R open file system right
  --  'A' to add new file or directory
  --  'D' to delete file
  --  'R' to rename file
  --  'S' to horizontal split, 's' to vertical split
  "nvim-neo-tree/neo-tree.nvim", 
  branch = "v3.x", 
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  }, 
  lazy = false,
  config = function()
    vim.keymap.set('n', '<C-l>', ':Neotree filesystem reveal left<CR>', {})
    vim.keymap.set('n', '<C-r>', ':Neotree filesystem reveal right<CR>', {})
  end
}
