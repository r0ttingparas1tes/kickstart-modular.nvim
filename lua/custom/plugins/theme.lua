local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/tokyonight.nvim' }

local palette_file = vim.fn.expand '~/.config/colors/accent-nvim.lua'

local function apply()
  -- Fall back to stock tokyonight if the file is missing or broken
  local ok, m = pcall(dofile, palette_file)
  if not ok then
    vim.notify('accent-nvim.lua failed to load: ' .. tostring(m), vim.log.levels.WARN)
    m = nil
  end

  ---@diagnostic disable-next-line: missing-fields
  require('tokyonight').setup {
    style = 'storm', -- match the storm palette your matugen template derives from
    transparent = true,
    styles = {
      comments = { italic = false }, -- Disable italics in comments
      sidebars = 'transparent',
      floats = 'transparent',
    },
    on_colors = function(c)
      if m then
        for name, value in pairs(m.palette) do
          if name ~= 'none' then -- 'none' is not a tokyonight color key
            c[name] = value
          end
        end
      end
    end,
    on_highlights = function(hl, _)
      hl.Pmenu = { link = 'Normal' }
      if m then
        -- Mutate existing highlight tables instead of replacing them,
        -- so we don't drop attributes tokyonight already set (e.g. FloatBorder.bg).
        hl.Visual = hl.Visual or {}
        hl.Visual.bg = m.selection

        hl.CursorLineNr = hl.CursorLineNr or {}
        hl.CursorLineNr.fg = m.accent
        hl.CursorLineNr.bold = true

        hl.IncSearch = hl.IncSearch or {}
        hl.IncSearch.fg = m.on_accent
        hl.IncSearch.bg = m.accent

        hl.FloatBorder = hl.FloatBorder or {}
        hl.FloatBorder.fg = m.accent
      end
    end,
  }
  vim.cmd.colorscheme 'tokyonight'
end

apply()

vim.api.nvim_create_autocmd('Signal', {
  group = vim.api.nvim_create_augroup('matugen-reload', { clear = true }),
  pattern = 'SIGUSR1',
  callback = vim.schedule_wrap(apply),
})

-- vim: ts=2 sts=2 sw=2 et
