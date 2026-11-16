return {
  -- Noice enhances Neovim's UI for messages, command-line, and LSP interactions, creating a more modern interface.
  "folke/noice.nvim",

  -- Loads when Neovim is in a "lazy" state (to optimize startup performance).
  event = "VeryLazy",

  dependencies = {
    -- Required dependency providing UI components for Noice.
    "MunifTanjim/nui.nvim",

    -- Provides notification handling (popup messages and alerts).
    "rcarriga/nvim-notify",
  },

  config = function()
    -- Configure the main Noice plugin.
    require("noice").setup({
      lsp = {
        -- Enables LSP progress notifications (e.g., “Analyzing...”, “Loading project...”).
        progress = { enabled = true },

        -- Overrides certain default LSP functions to display improved markdown and completion documentation.
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },

        -- Enables diagnostic display customization.
        diagnostics = {
          enabled = true,
          filter = { event = "BufWritePost" },
        },
      },

      -- Predefined interface presets for layout and behavior.
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = false,
        inc_rename = false,
        lsp_doc_border = true,
      },

      -- Defines routes (rules) for how certain messages are displayed or filtered.
      routes = {
        {
          -- Hides “written” messages (e.g., “file written”).
          filter = { event = "msg_show", kind = "", find = "written" },
          opts = { skip = true },
        },
        {
          -- Highlights error messages with a red border and prevents timeout.
          filter = { event = "msg_show", kind = "error" },
          opts = { highlight = "ErrorMsg", timeout = false, stop = true },
        },
      },

      -- Customizes the appearance of UI views (command line, popup menus, LSP docs, etc.).
      views = {
        cmdline_popup = {
          border = {
            style = "rounded",
            padding = { 0, 1 },
            highlight = "FloatBorder",
          },
          win_options = {
            winhighlight = "NormalFloat:NormalFloat,FloatBorder:FloatBorder",
          },
          position = { row = "50%", col = "50%", relative = "editor" },
        },
        popupmenu = {
          backend = "nui",
          kind_icons = true,
        },
        lsp_doc_split = {
          position = "bottom",
          size = "20%",
          border = { style = "rounded", highlight = "FloatBorder" },
        },
      },
    })

    -- nvim-notify itself is configured once in plugins/notify.lua (that file
    --     also sets its background colour, sizing and border, plus the LSP
    --     message handler). A second require("notify").setup() call used to sit
    --     here and run after that one (this plugin loads on VeryLazy, later than
    --     notify.lua's immediate config), silently overwriting all of it back to
    --     nvim-notify's own defaults.

    -- Integrates Noice with Telescope for enhanced command and message search.
    require("telescope").load_extension("noice")
  end,
}

