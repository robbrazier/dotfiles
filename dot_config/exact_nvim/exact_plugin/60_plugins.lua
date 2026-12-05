local add, on_event, now_if_args = Config.add, Config.on_event, Config.now_if_args

-- Formatting --

now_if_args(function()
  add { 'https://github.com/stevearc/conform.nvim' }

  local ensure = { 'gofumpt', 'ruff' }
  local registry = require 'mason-registry'
  registry.refresh(function()
    for _, name in ipairs(ensure) do
      local ok, pkg = pcall(registry.get_package, name)
      if ok and not pkg:is_installed() then
        pkg:install()
      end
    end
  end)

  ---@diagnostic disable-next-line: param-type-mismatch
  require('conform').setup {
    default_format_opts = {
      -- Allow formatting from LSP server if no dedicated formatter is available
      lsp_format = 'fallback',
    },
    formatters_by_ft = {
      python = { 'ruff_format' },
      go = { 'gofumpt' },
    },
  }

  Config.new_autocmd('BufWritePre', '*', function(args)
    require('conform').format { bufnr = args.buf }
  end, 'Format on Save')
end)

-- on_event('BufReadPre,BufNewFile', function()
--   add { 'https://github.com/nmac427/guess-indent.nvim' }
--   require('guess-indent').setup()
-- end)

-- Snippets --

on_event('InsertEnter', function()
  add { 'https://github.com/rafamadriz/friendly-snippets' }
end)
