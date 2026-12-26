vim.lsp.enable 'nixd'

-- Formatting
local conform = require 'conform'
conform.formatters_by_ft.nix = { 'alejandra' }

vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('custom-nix-format', { clear = true }),
  pattern = '*.nix',
  callback = function(args) conform.format { bufnr = args.buf, timeout_ms = 1000 } end,
})
