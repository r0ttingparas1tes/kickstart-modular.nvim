vim.pack.add({
  "https://github.com/ellisonleao/gruvbox.nvim"
})

local palette_file = vim.fn.expand("~/.config/colors/accent-nvim.lua")

local function apply()
  local ok, m = pcall(dofile, palette_file)
  if not ok then m = nil end

  local overrides = { Pmenu = { link = "Normal" } }
  if m then
    overrides.Visual = { bg = m.selection }
    overrides.CursorLineNr = { fg = m.accent, bold = true }
    overrides.IncSearch = { fg = m.on_accent, bg = m.accent }
    overrides.FloatBorder = { fg = m.accent }
  end

  require("gruvbox").setup({
    transparent_mode = true,
    palette_overrides = m and m.palette or {},
    overrides = overrides,
  })
  vim.cmd.colorscheme("gruvbox")
end

apply()

vim.api.nvim_create_autocmd("Signal", {
  group = vim.api.nvim_create_augroup("matugen-reload", { clear = true }),
  pattern = "SIGUSR1",
  callback = vim.schedule_wrap(apply),
})
