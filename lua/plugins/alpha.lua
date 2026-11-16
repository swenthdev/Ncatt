return {
  "goolord/alpha-nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },

  config = function()
    -- Load the Alpha plugin and use the "dashboard" theme.
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    -- Define the ASCII art header displayed at the top of the dashboard.
    dashboard.section.header.val = {
      [[                                               ]],
      [[                                               ]],
      [[                                               ]],
      [[                                               ]],
      [[                                               ]],
      [[            ▐ ▄  ▄▄·  ▄▄▄· ▄▄▄▄▄▄▄▄▄▄          ]],
      [[           •█▌▐█▐█ ▌▪▐█ ▀█ •██  •██            ]],
      [[           ▐█▐▐▌██ ▄▄▄█▀▀█  ▐█.▪ ▐█.▪          ]],
      [[           ██▐█▌▐███▌▐█ ▪▐▌ ▐█▌· ▐█▌·          ]],
      [[           ▀▀ █▪·▀▀▀  ▀  ▀  ▀▀▀  ▀▀▀           ]],
      [[                                               ]],
      [[                                               ]],
      [[                By swenthdev                   ]],
      [[                                               ]],
      [[                                               ]],
      [[                                               ]],
      [[                                               ]],
      [[                                               ]],

    }

    -- Define buttons for quick actions like creating files or opening Telescope.
    -- weckt: "Resume" restores this folder's last session (it used to
    --     reopen the dashboard itself); Sessions, Lazy, Mason and the config
    --     one key away.
    dashboard.section.buttons.val = {
      dashboard.button("N", "  New file", ":ene <BAR> startinsert<CR>"),
      dashboard.button("F", "  Find file", ":Telescope find_files<CR>"),
      dashboard.button("R", "  Recent files", ":Telescope oldfiles<CR>"),
      dashboard.button("G", "  Find text", ":Telescope live_grep<CR>"),
      dashboard.button("I", "  Resume", ":SessionManager load_current_dir_session<CR>"),
      dashboard.button("S", "  Sessions", ":SessionManager load_session<CR>"),
      dashboard.button("C", "  Config", ":cd " .. vim.fn.stdpath("config") .. " | Telescope find_files<CR>"),
      dashboard.button("L", "  Lazy", ":Lazy<CR>"),
      dashboard.button("M", "  Mason", ":Mason<CR>"),
      dashboard.button("Q", "  Quit", ":qa<CR>"),
    }

    -- Apply highlight group to each button for consistent styling.
    for _, button in ipairs(dashboard.section.buttons.val) do
      button.opts.hl = "AlphaButton"
    end

    -- Initialize Alpha with the configured dashboard options.
    alpha.setup(dashboard.opts)

    -- Footer with the plugin count and the startup time, once lazy.nvim
    --     has measured it.
    vim.api.nvim_create_autocmd("User", {
      once = true,
      pattern = "LazyVimStarted",
      callback = function()
        local stats = require("lazy").stats()
        local ms = math.floor(stats.startuptime * 10 + 0.5) / 10
        dashboard.section.footer.val = stats.loaded .. "/" .. stats.count .. " plugins · " .. ms .. " ms"
        pcall(vim.cmd.AlphaRedraw)
      end,
    })
  end,
}


