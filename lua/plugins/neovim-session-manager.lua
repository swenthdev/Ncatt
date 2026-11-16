return {
  -- Neovim Session Manager helps manage, save, and restore sessions (open buffers, windows, tabs, etc.).
  'Shatur/neovim-session-manager',

  config = function()
    -- Loads and configures the session manager.
    require('session_manager').setup({
      -- Disables automatic session loading on startup.
      autoload_mode = require('session_manager.config').AutoloadMode.Disabled,

      -- Sets the directory where sessions will be saved.
      sessions_dir = vim.fn.expand("~/.config/nvim/sessions/"),
    })
  end
}

