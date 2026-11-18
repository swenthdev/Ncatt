return {
  "nvim-lualine/lualine.nvim",
  config = function()
    -- weckt: the section colours are read from the palette when lualine is
    --     set up, so it is set up again on every theme change (theme-sync)
    local function setup()
      -- Load Lualine and build the palette from the active weckt theme
      --     (vim.g.weckt_colorscheme, written to flavor.lua by weckt-theme).
      local lualine = require('lualine')
      local colors = require('weckt-palette')

      -- Define background/foreground colors for different modes (normal, insert, visual, command).
      local mode_color = {
        n = { bg = colors.blue, fg = colors.crust },
        i = { bg = colors.green, fg = colors.crust },
        v = { bg = colors.yellow, fg = colors.crust },
        c = { bg = colors.peach, fg = colors.crust },
      }

      -- Function that returns the appropriate color scheme based on the current Vim mode.
      local function mode_color_fn()
        local mode = vim.fn.mode()
        return mode_color[mode] or { bg = colors.blue, fg = colors.crust }
      end

      -- Configure Lualine with sections, colors, and separators.
      lualine.setup({
        options = {
          -- Enables a global statusline for all windows.
          globalstatus = true,
          -- 'auto' derives the theme from the active colorscheme.
          theme = 'auto',
          -- Decorative separators between sections.
          section_separators = { left = '', right = '' },
        },
        sections = {
          -- Section A
          -- Displays the current mode (NORMAL, INSERT, etc.) with dynamic color.
          lualine_a = {
            {
              'mode',
              separator = { left = '', right = '' },
              padding = { left = 1, right = 1 },
              color = mode_color_fn,
            },
          },

          -- Section B
          -- Shows current Git branch and LSP diagnostics.
          lualine_b = {
            {
              'branch',
              separator = { left = '', right = '' },
              color = { bg = colors.mauve, fg = colors.crust },
            },
            {
              'diagnostics',
              separator = { left = '', right = '' },
              color = { bg = colors.surface0, fg = colors.sky },
            },
          },

          -- Section C
          -- Displays filename and filesize (only if file > 0 bytes).
          lualine_c = {
            {
              'filename',
              separator = { left = '', right = '' },
              color = { bg = colors.text, fg = colors.crust },
            },
            {
              'filesize',
              cond = function() return vim.fn.getfsize(vim.fn.expand('%')) > 0 end,
              separator = { left = '', right = '' },
              color = { bg = colors.red, fg = colors.crust },
            },
          },

          -- Section X
          -- Displays file format (unix, dos) and encoding (utf-8, etc.).
          lualine_x = {
            {
              'fileformat',
              separator = { left = '', right = '' },
              color = { bg = colors.mauve, fg = colors.crust },
            },
            {
              'encoding',
              separator = { left = '', right = '' },
              color = { bg = colors.surface0, fg = colors.yellow },
            },
          },

          -- Section Y
          -- Shows the current filetype and the progress percentage through the file.
          lualine_y = {
            {
              'filetype',
              separator = { left = '', right = '' },
              color = { bg = colors.text, fg = colors.crust },
            },
            {
              'progress',
              separator = { left = '', right = '' },
              color = { bg = colors.surface0, fg = colors.teal },
            },
          },

          -- Section Z
          -- Displays the cursor’s current location (line and column) with mode color.
          lualine_z = {
            {
              'location',
              separator = { left = '', right = '' },
              padding = { left = 1, right = 1 },
              color = mode_color_fn,
            },
          },
        },
      })
    end
    setup()
    require("theme-sync").on("lualine", setup, 80)
  end
}

