return {
  {
    "catppuccin/nvim",
    lazy = false,
    name = "catppuccin",
    priority = 1000,
    config = function()
      -- Load and configure the Catppuccin colorscheme with preferred options.
      require("catppuccin").setup({
        -- Automatically detect light or dark mode and apply the corresponding flavor.
        flavour = "auto",

        -- Define the specific Catppuccin flavors for light and dark backgrounds.
        background = {
          light = "latte",
          dark = "mocha",
        },

        -- Disable transparency for the background (set to true if you use a transparent terminal).
        transparent_background = false,

        -- Hide end-of-buffer symbols (like ~ at the end of files).
        show_end_of_buffer = false,

        -- Disable terminal color overrides.
        term_colors = false,

        -- Option to dim inactive windows for better focus.
        dim_inactive = {
          enabled = false,
          shade = "dark",
          percentage = 0.15,
        },

        -- Global style toggles for font decorations.
        no_italic = false,
        no_bold = false,
        no_underline = false,

        -- Define individual text style preferences for syntax groups.
        styles = {
          comments = { "italic" },
          conditionals = { "italic" },
          loops = {},
          functions = {},
          keywords = {},
          strings = {},
          variables = {},
          numbers = {},
          booleans = {},
          properties = {},
          types = {},
          operators = {},
        },

        -- Optional overrides for specific colors.
        color_overrides = {},

        -- Define custom highlights (empty by default).
        custom_highlights = {},

        -- Enable default integrations with other plugins. Renamed from
        --     `default_integrations` upstream; the old name is now silently
        --     ignored (harmless here since the new option also defaults to true).
        auto_integrations = true,

        -- Configure integrations with specific plugins.
        integrations = {
          cmp = true,         -- Enable integration with nvim-cmp (autocompletion)

          gitsigns = true,    -- Integrate Git status signs

          nvimtree = true,    -- Apply theme colors to nvim-tree

          treesitter = true,  -- Enable TreeSitter syntax highlighting integration

          neotree = true,     -- Enable Catppuccin colors for Neo-tree

          notify = false,     -- Disable integration with nvim-notify

          mini = {            -- Integration for Mini.nvim modules
            enabled = true,
            indentscope_color = "",
          },
        },
      })
    end
  }
}

