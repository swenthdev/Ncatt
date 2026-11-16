return {
  -- Enables seamless navigation between Neovim and tmux panes using keybindings.
  "alexghergh/nvim-tmux-navigation",

  config = function()
    -- Load the nvim-tmux-navigation plugin with default settings.
    require('nvim-tmux-navigation').setup({})

    -- Map Ctrl + h/j/k/l to move between tmux and Neovim splits.
    vim.keymap.set("n", "<C-h>", "<Cmd>NvimTmuxNavigateLeft<CR>", {})
    vim.keymap.set("n", "<C-j>", "<Cmd>NvimTmuxNavigateDown<CR>", {})
    vim.keymap.set("n", "<C-k>", "<Cmd>NvimTmuxNavigateUp<CR>", {})
    vim.keymap.set("n", "<C-l>", "<Cmd>NvimTmuxNavigateRight<CR>", {})
  end,
}

