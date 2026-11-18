return {
  -- Notification plugin for Neovim — provides elegant, animated popup messages.
  'rcarriga/nvim-notify',

  config = function()
    -- Load the notify module.
    local notify = require('notify')

    -- Keymap to open the notification history window.
    vim.keymap.set("n", "<leader>m", ":Notifications<CR>", { noremap = true, silent = true })

    -- Main configuration for nvim-notify.
    notify.setup({
      stages = "fade",  -- Animation style for showing/hiding notifications.
      timeout = 3000,   -- Duration in milliseconds before a message disappears.
      background_colour = "Normal",  -- Notification background color.
      minimum_width = 50,  -- Minimum notification width.
      max_width = function() return math.floor(vim.o.columns * 0.4) end, -- Limit width to 40% of window.
      max_height = function() return math.floor(vim.o.lines * 0.2) end,  -- Limit height to 20% of window.
      top_down = true,  -- Display notifications from top to bottom.
      render = "default", -- Default rendering style.

      -- Custom behavior for notification window appearance.
      on_open = function(win)
        vim.api.nvim_win_set_config(win, { zindex = 1000 }) -- Keeps window on top.
        vim.wo[win].wrap = false -- Disable line wrapping.
        vim.api.nvim_win_set_config(win, { style = "minimal", border = "rounded" }) -- Rounded border style.
      end,
    })

    -- Load the active weckt palette for consistent styling.
    -- weckt: the severity colours follow the theme (theme-sync re-applies
    --     them after every colorscheme change)
    local function apply_notify_hl()
      local colors = require('weckt-palette')

      -- Define highlight groups for notification borders by severity.
      vim.api.nvim_set_hl(0, "NotifyERRORBorder", { fg = colors.red, bg = colors.base })
      vim.api.nvim_set_hl(0, "NotifyWARNBorder",  { fg = colors.yellow, bg = colors.base })
      vim.api.nvim_set_hl(0, "NotifyINFOBorder",  { fg = colors.green, bg = colors.base })
      vim.api.nvim_set_hl(0, "NotifyDEBUGBorder", { fg = colors.teal, bg = colors.base })

      -- Define colors for notification titles by severity.
      vim.api.nvim_set_hl(0, "NotifyERRORTitle", { fg = colors.red })
      vim.api.nvim_set_hl(0, "NotifyWARNTitle",  { fg = colors.yellow })
      vim.api.nvim_set_hl(0, "NotifyINFOTitle",  { fg = colors.green })
      vim.api.nvim_set_hl(0, "NotifyDEBUGTitle", { fg = colors.teal })

      -- Define text color for notification bodies.
      vim.api.nvim_set_hl(0, "NotifyERRORBody", { fg = colors.text })
      vim.api.nvim_set_hl(0, "NotifyWARNBody",  { fg = colors.text })
      vim.api.nvim_set_hl(0, "NotifyINFOBody",  { fg = colors.text })
      vim.api.nvim_set_hl(0, "NotifyDEBUGBody", { fg = colors.text })
    end
    apply_notify_hl()
    require("theme-sync").on("notify", apply_notify_hl, 70)

    -- Override the LSP "window/showMessage" handler to display messages via notify.
    vim.lsp.handlers["window/showMessage"] = function(_, method, params, _)
      local severity = ({
        [1] = "ERROR",
        [2] = "WARN",
        [3] = "INFO",
        [4] = "DEBUG",
      })[params.type]
      notify(method.message, severity, { title = "LSP" })
    end

    -- Show LSP diagnostics as notifications after each file save.
    vim.api.nvim_create_autocmd("BufWritePost", {
      callback = function()
        local diagnostics = vim.diagnostic.get(0)
        for _, diagnostic in ipairs(diagnostics) do
          local severity = ({
            [vim.diagnostic.severity.ERROR] = "ERROR",
            [vim.diagnostic.severity.WARN]  = "WARN",
            [vim.diagnostic.severity.INFO]  = "INFO",
            [vim.diagnostic.severity.HINT]  = "DEBUG",
          })[diagnostic.severity]
          notify(diagnostic.message, severity, { title = "LSP Diagnostic", timeout = 4000 })
        end
      end,
    })

    -- Configure Neovim diagnostic display options (for inline and floating messages).
    vim.diagnostic.config({
      virtual_text = true,  -- Show diagnostics inline.
      signs = true,         -- Show signs in the gutter.
      update_in_insert = true, -- Update diagnostics while typing.
      severity_sort = true, -- Sort diagnostics by severity.
      float = {
        source = true,
        border = "rounded", -- Rounded border for floating diagnostic windows.
        format = function(diagnostic)
          return string.format("%s (%s)", diagnostic.message, diagnostic.source or "")
        end,
      },
    })
  end,
}

