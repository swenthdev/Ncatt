-- Everyday editing helpers. All of them load on demand (an event, a key or a
--     command), so startup stays as fast as before.
return {
  {
    -- Shows the keys that can follow a prefix (press <Space> and wait).
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      win = { border = "rounded" },
      spec = {
        { "<leader>b", group = "Buffers" },
        { "<leader>c", group = "Code" },
        { "<leader>d", group = "Debug" },
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git / LSP" },
        { "<leader>l", group = "LazyGit" },
        { "<leader>r", group = "Rename" },
        { "<leader>u", group = "Toggles" },
        { "<leader>x", group = "Diagnostics / lists" },
      },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Keymaps of this buffer",
      },
    },
  },
  {
    -- Lists of diagnostics, symbols, quickfix and TODOs in a side panel.
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<Cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (project)" },
      { "<leader>xb", "<Cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Diagnostics (this file)" },
      { "<leader>xs", "<Cmd>Trouble symbols toggle focus=false<CR>", desc = "Symbols outline" },
      { "<leader>xq", "<Cmd>Trouble qflist toggle<CR>", desc = "Quickfix list" },
      { "<leader>xt", "<Cmd>Trouble todo toggle<CR>", desc = "TODO list" },
    },
  },
  {
    -- Highlights TODO/FIXME/HACK/NOTE comments and finds them.
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO" },
      { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous TODO" },
      { "<leader>ft", "<Cmd>TodoTelescope<CR>", desc = "Find TODOs" },
    },
  },
  {
    -- Add/change/delete surrounding pairs: ysiw" , cs"' , ds( ...
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },
  {
    -- Keeps the current function/class header visible at the top.
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = { max_lines = 3, multiline_threshold = 1 },
    keys = {
      { "<leader>uc", "<Cmd>TSContext toggle<CR>", desc = "Toggle sticky context" },
    },
  },
  {
    -- Shows colours inline (#cba6f7, rgb(), Tailwind classes) with a swatch.
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      render = "virtual",
      virtual_symbol = "■",
      virtual_symbol_position = "inline",
      enable_tailwind = true,
    },
  },
  {
    -- lazygit in a floating window (lazygit is installed with weckt's apps).
    "kdheepak/lazygit.nvim",
    cond = function()
      return vim.fn.executable("lazygit") == 1
    end,
    cmd = { "LazyGit", "LazyGitCurrentFile", "LazyGitLog" },
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>lg", "<Cmd>LazyGit<CR>", desc = "LazyGit" },
      { "<leader>lf", "<Cmd>LazyGitCurrentFile<CR>", desc = "LazyGit (this file's repo)" },
    },
  },
}
