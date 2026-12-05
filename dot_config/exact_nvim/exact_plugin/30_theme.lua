local add, now = Config.add, Config.now

now(function()
  -- Install only those that you need
  add {
    { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
  }

  require('catppuccin').setup {
    compile_path = vim.fn.stdpath 'cache' .. '/catppuccin',
    default_integrations = false,
    auto_integrations = true,
    transparent_background = true,
    background = {
      dark = 'mocha',
      light = 'latte',
    },
  }

  -- Enable only one
  vim.cmd.colorscheme 'catppuccin'
end)
