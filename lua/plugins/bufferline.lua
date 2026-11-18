return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()

    -- Applies all custom highlight groups for bufferline using the
    --     weckt palette (Catppuccin-named keys). This function is called on startup and
    --     re-applied on every colorscheme change or new buffer load.
    local function apply_bufferline_highlights()
      local palette = require("weckt-palette")

      -- Background color definitions per tab state.
      --     fill_bg     → empty area between tabs and window edge (matches Normal bg → invisible).
      --     inactive_bg → inactive tabs (slightly darker than base).
      --     visible_bg  → visible buffer in a split (slightly lighter than base).
      --     active_bg   → active/selected tab (darkest, most differentiated).
      local fill_bg     = palette.base
      local inactive_bg = palette.mantle
      local visible_bg  = palette.surface0
      local active_bg   = palette.crust

      -- Fill area highlights (empty space in the bufferline bar).
      vim.api.nvim_set_hl(0, "BufferLineFill",        { bg = fill_bg })
      vim.api.nvim_set_hl(0, "BufferLineTabClose",    { fg = palette.red,  bg = fill_bg })
      vim.api.nvim_set_hl(0, "BufferLineTabSelected", { fg = palette.text, bg = active_bg })

      -- Buffer tab highlights for each state: inactive, visible (split), selected (active).
      vim.api.nvim_set_hl(0, "BufferLineBackground",
        { fg = palette.overlay0, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineBufferVisible",
        { fg = palette.overlay2, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineBufferSelected",
        { fg = palette.text, bg = active_bg, bold = true, italic = false })

      -- Left-side indicator icon for the active tab.
      vim.api.nvim_set_hl(0, "BufferLineIndicatorSelected",
        { fg = palette.mauve, bg = active_bg })

      -- Slant-style separators between tabs.
      --     The triangle is drawn using the fg color of the separator.
      --     Logic: fg = fill color (so the triangle "cuts" into the background),
      --            bg = color of the tab the separator belongs to.
      vim.api.nvim_set_hl(0, "BufferLineSeparator",
        { fg = fill_bg,     bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineSeparatorVisible",
        { fg = fill_bg,     bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineSeparatorSelected",
        { fg = inactive_bg, bg = active_bg })

      -- Modified buffer indicator icon (shown when buffer has unsaved changes).
      vim.api.nvim_set_hl(0, "BufferLineModified",
        { fg = palette.peach, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineModifiedVisible",
        { fg = palette.peach, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineModifiedSelected",
        { fg = palette.peach, bg = active_bg })

      -- Close button highlights per tab state.
      vim.api.nvim_set_hl(0, "BufferLineCloseButton",
        { fg = palette.overlay0, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineCloseButtonVisible",
        { fg = palette.overlay2, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineCloseButtonSelected",
        { fg = palette.red,      bg = active_bg })

      -- General diagnostic icon highlights per tab state.
      vim.api.nvim_set_hl(0, "BufferLineDiagnostic",
        { fg = palette.overlay0, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineDiagnosticVisible",
        { fg = palette.overlay0, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineDiagnosticSelected",
        { fg = palette.overlay1, bg = active_bg, bold = true })

      -- Error diagnostic highlights (LSP errors).
      vim.api.nvim_set_hl(0, "BufferLineError",
        { fg = palette.red, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineErrorVisible",
        { fg = palette.red, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineErrorSelected",
        { fg = palette.red, bg = active_bg, bold = true })
      vim.api.nvim_set_hl(0, "BufferLineErrorDiagnostic",
        { fg = palette.red, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineErrorDiagnosticVisible",
        { fg = palette.red, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineErrorDiagnosticSelected",
        { fg = palette.red, bg = active_bg })

      -- Warning diagnostic highlights (LSP warnings).
      vim.api.nvim_set_hl(0, "BufferLineWarning",
        { fg = palette.yellow, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineWarningVisible",
        { fg = palette.yellow, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineWarningSelected",
        { fg = palette.yellow, bg = active_bg, bold = true })
      vim.api.nvim_set_hl(0, "BufferLineWarningDiagnostic",
        { fg = palette.yellow, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineWarningDiagnosticVisible",
        { fg = palette.yellow, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineWarningDiagnosticSelected",
        { fg = palette.yellow, bg = active_bg })

      -- Info diagnostic highlights (LSP info messages).
      vim.api.nvim_set_hl(0, "BufferLineInfo",
        { fg = palette.sky, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineInfoVisible",
        { fg = palette.sky, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineInfoSelected",
        { fg = palette.sky, bg = active_bg, bold = true })

      -- Hint diagnostic highlights (LSP hints/suggestions).
      vim.api.nvim_set_hl(0, "BufferLineHint",
        { fg = palette.teal, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineHintVisible",
        { fg = palette.teal, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineHintSelected",
        { fg = palette.teal, bg = active_bg, bold = true })

      -- Duplicate buffer name highlights (when two buffers share the same filename).
      vim.api.nvim_set_hl(0, "BufferLineDuplicate",
        { fg = palette.overlay0, bg = inactive_bg, italic = true })
      vim.api.nvim_set_hl(0, "BufferLineDuplicateVisible",
        { fg = palette.subtext0, bg = visible_bg,  italic = true })
      vim.api.nvim_set_hl(0, "BufferLineDuplicateSelected",
        { fg = palette.subtext1, bg = active_bg,   italic = true })

      -- DevIcons background fix. nvim-web-devicons assigns its own background
      --     color when creating highlight groups, which causes incorrect icon colors.
      --     This loop iterates over all generated BufferLineDevIcon groups and
      --     overrides their background with the correct color per tab state.
      for _, group in ipairs(vim.fn.getcompletion("BufferLineDevIcon", "highlight")) do
        local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
        if ok and hl then
          local bg
          if group:match("Selected$") then
            bg = active_bg
          elseif group:match("Visible$") then
            bg = visible_bg
          else
            bg = inactive_bg
          end
          vim.api.nvim_set_hl(0, group, {
            fg = hl.fg and string.format("#%06x", hl.fg) or palette.blue,
            bg = bg,
          })
        end
      end

      -- Explicit fix for the Default DevIcon groups (fallback icon when
      --     no specific filetype icon is found).
      vim.api.nvim_set_hl(0, "BufferLineDevIconDefaultInactive",
        { fg = palette.overlay1, bg = inactive_bg })
      vim.api.nvim_set_hl(0, "BufferLineDevIconDefaultVisible",
        { fg = palette.subtext1, bg = visible_bg })
      vim.api.nvim_set_hl(0, "BufferLineDevIconDefaultSelected",
        { fg = palette.blue,     bg = active_bg })
    end

    -- weckt: a new table on every setup: bufferline keeps and mutates the
    --     one it gets (the highlights function became a fixed table, so a
    --     second setup brought back the old theme's colours)
    local ok_ctp, ctp_bufferline = pcall(require, "catppuccin.special.bufferline")
    local function make_opts()
    local opts = {
      options = {
        -- weckt: bufferline's groups are set as "default" while themable,
        --     so a later setup could never replace the colours of the
        --     first one (a fresh start kept Mocha's in Latte); the colours
        --     come from catppuccin below instead
        themable = false,
        -- Display mode: "buffers" shows open buffers, "tabs" shows vim tabs.
        mode = "buffers",

        -- Disable buffer numbering (set "ordinal" or "buffer_id" to enable).
        numbers = "none",

        -- Command to close a buffer when clicking its close button or right-clicking.
        close_command       = "bdelete! %d",
        right_mouse_command = "bdelete! %d",

        -- Command to switch to a buffer on left click.
        left_mouse_command  = "buffer %d",

        -- Disable middle mouse button action.
        middle_mouse_command = nil,

        -- Active buffer indicator style: "icon" shows a small icon on the left side.
        indicator = {
          icon  = "▎",
          style = "icon",
        },

        -- Icons for buffer close button, modified state, global close, and truncation markers.
        buffer_close_icon   = "󰅖",
        modified_icon       = "●",
        close_icon          = "󰅖",
        left_trunc_marker   = "",
        right_trunc_marker  = "",

        -- Maximum characters for the buffer name and directory prefix.
        max_name_length   = 24,
        max_prefix_length = 18,

        -- Minimum tab width in characters.
        tab_size = 24,

        -- Enable LSP diagnostics integration in the bufferline.
        --     diagnostics_update_in_insert: avoid updating while typing.
        diagnostics = "nvim_lsp",
        diagnostics_update_in_insert = false,

        -- Custom diagnostic indicator showing the error/warning icon and count.
        diagnostics_indicator = function(count, level)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end,

        -- Reserve space for neo-tree on the left side when it is open.
        --     separator = true adds a visual divider between neo-tree and the bufferline.
        offsets = {
          {
            filetype   = "neo-tree",
            text       = "File Explorer",
            highlight  = "Directory",
            text_align = "left",
            separator  = true,
          },
        },

        -- Visibility toggles for icons and indicators in the bufferline.
        show_buffer_icons       = true,
        show_buffer_close_icons = true,
        show_close_icon         = false,
        show_tab_indicators     = true,

        -- Allow tabs to have variable width (false = tabs can grow/shrink).
        enforce_regular_tabs = false,

        -- Always show the bufferline, even when only one buffer is open.
        always_show_bufferline = true,

        -- Use slant-style separators between tabs (triangle shape).
        --     Other options: "slope", "thick", "thin", { left = "", right = "" }.
        separator_style = "slant",

        -- Hover interaction: reveal the close button after 180ms of hovering.
        hover = {
          enabled = true,
          delay   = 180,
          reveal  = { "close" },
        },

        -- Sort buffers so that the most recently opened one appears after the current.
        sort_by = "insert_after_current",
      },
    }
    -- every bufferline group from the active Catppuccin flavour (worked out
    --     again on each theme change); bufferline's own derived colours came
    --     out near black on Latte after a live switch. The custom groups
    --     below still win.
    if ok_ctp then
      opts.highlights = ctp_bufferline.get_theme()
    end
    return opts
    end
    require("bufferline").setup(make_opts())

    -- Apply custom highlights immediately after bufferline setup.
    apply_bufferline_highlights()

    -- weckt: on every colorscheme change bufferline is set up again: it
    --     works its derived colours and icon highlights out at setup, so a
    --     live Mocha <-> Latte switch left the tabs and icons in the old
    --     theme. Last in theme-sync's order: it uses the refreshed icons.
    require("theme-sync").on("bufferline", function()
      require("bufferline.highlights").reset_icon_hl_cache()
      require("bufferline").setup(make_opts())
      apply_bufferline_highlights()
      -- the icon groups are made again on the next redraw: re-apply after it
      vim.schedule(function()
        pcall(vim.cmd.redrawtabline)
        apply_bufferline_highlights()
      end)
    end, 90)

    -- Re-apply highlights when a new buffer is added. DevIcon highlight groups
    --     are created lazily, so they may not exist on the first call.
    vim.api.nvim_create_autocmd("BufAdd", {
      once     = false,
      callback = function()
        vim.schedule(apply_bufferline_highlights)
      end,
    })

    -- Keymaps for bufferline navigation and buffer management.
    local map = function(key, cmd, desc)
      vim.keymap.set("n", key, cmd, { silent = true, desc = desc })
    end

    -- Cycle between buffers.
    map("<leader>bp", "<Cmd>BufferLineCyclePrev<CR>",   "Previous buffer")
    map("<leader>bn", "<Cmd>BufferLineCycleNext<CR>",   "Next buffer")

    -- Close buffers relative to current position.
    map("<leader>bo", "<Cmd>BufferLineCloseOthers<CR>", "Close other buffers")
    map("<leader>br", "<Cmd>BufferLineCloseRight<CR>",  "Close buffers to the right")
    map("<leader>bl", "<Cmd>BufferLineCloseLeft<CR>",   "Close buffers to the left")
    map("<leader>bd", "<Cmd>bdelete<CR>",               "Close current buffer")

    -- Jump directly to a buffer by its position number.
    --     Useful when numbers = "ordinal" is set.
    map("<leader>b1", "<Cmd>BufferLineGoToBuffer 1<CR>", "Go to buffer 1")
    map("<leader>b2", "<Cmd>BufferLineGoToBuffer 2<CR>", "Go to buffer 2")
    map("<leader>b3", "<Cmd>BufferLineGoToBuffer 3<CR>", "Go to buffer 3")
    map("<leader>b4", "<Cmd>BufferLineGoToBuffer 4<CR>", "Go to buffer 4")
    map("<leader>b5", "<Cmd>BufferLineGoToBuffer 5<CR>", "Go to buffer 5")
  end,
}
