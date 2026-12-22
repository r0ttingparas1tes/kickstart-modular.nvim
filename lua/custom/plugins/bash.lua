vim.lsp.enable('bashls')

vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = { '*.sh', '*.bash' },
  callback = function(args)
    vim.lsp.buf.format({ bufnr = args.buf, name = 'bashls' })
  end,
})
