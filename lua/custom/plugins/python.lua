vim.lsp.config('ruff', {
  on_attach = function(client)
    client.server_capabilities.hoverProvider = false
  end,
})

vim.lsp.enable { 'pyright', 'ruff' }

-- Formatting
local conform = require 'conform'
conform.formatters_by_ft.python = { 'ruff_organize_imports', 'ruff_format' }

vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('custom-python-format', { clear = true }),
  pattern = '*.py',
  callback = function(args) conform.format { bufnr = args.buf, timeout_ms = 1000 } end,
})

vim.pack.add { 'https://github.com/mfussenegger/nvim-dap-python' }
require('dap-python').setup '/usr/bin/python'
