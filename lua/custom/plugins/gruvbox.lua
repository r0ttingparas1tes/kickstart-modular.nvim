vim.pack.add({
  "https://github.com/ellisonleao/gruvbox.nvim"
})

require("gruvbox").setup({
    transparent_mode = true,
    overrides = {
        Pmenu = { link = "Normal" },
    },
})
vim.cmd.colorscheme("gruvbox")
