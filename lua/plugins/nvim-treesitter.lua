-- check :h nvim-treesitter-commands for list of commands

return { 
  'nvim-treesitter/nvim-treesitter', 
  lazy = false, 
  build = ':TSUpdate',
  config = function()
    install_dir = vim.fn.stdpath('data') .. '/site'
    require('nvim-treesitter').install({ 
      'rust', 'javascript', 'zig', 'arduino',
      'bash', 'c', 'c_sharp', 'cmake', 'cpp',
      'css', 'gdscript', 'gdshader', 'git_config',
      'git_rebase', 'gitattributes', 'gitcommit', 'gitignore',
      'html', 'http', 'java', 'javadoc', 'doxygen',
      'godot_resource', 'jsdoc', 'json', 'json5',
      'liquid', 'llvm', 'luadoc', 'markdown', 'markdown_inline',
      'php', 'phpdoc', 'powershell', 'pymanifest', 'python',
      'regex', 'runescript', 'sql', 'typescript', 'xml', 'yaml'
    }):wait(300000) -- wait max. 5 minutes
  end
}
