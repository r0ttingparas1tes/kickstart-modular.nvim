vim.pack.add { 'https://github.com/b0o/SchemaStore.nvim' }


vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
      validate = { enable = true },
    },
  },
})
vim.lsp.enable('jsonls')

-- require('nvim-treesitter').install { 'json' }
-- vim.treesitter.language.register('json', 'jsonc')
