return {
  'windwp/nvim-autopairs',
  config = function()
    -- Load and configure the nvim-autopairs plugin to automatically insert matching pairs like (), {}, [].
    require('nvim-autopairs').setup({
      -- Disable autopairs in these specific filetypes (for example, Telescope prompt or Vimscript files).
      disable_filetype = { "TelescopePrompt", "vim" },
    })
  end
}

