return {
  {
    "tpope/vim-fugitive",
    -- Adds Git commands inside Neovim (e.g., :Git, :Gdiffsplit, :Gpush).
  },
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      -- Load and configure Gitsigns to display git diff signs in the sign column.
      require("gitsigns").setup({
        -- Hunk navigation and actions, only in buffers under git.
        on_attach = function(bufnr)
          local gs = require("gitsigns")
          local map = function(mode, keys, func, desc)
            vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = desc })
          end
          map("n", "]h", function() gs.nav_hunk("next") end, "Next git hunk")
          map("n", "[h", function() gs.nav_hunk("prev") end, "Previous git hunk")
          map({ "n", "v" }, "<leader>gs", ":Gitsigns stage_hunk<CR>", "Stage hunk")
          map({ "n", "v" }, "<leader>gR", ":Gitsigns reset_hunk<CR>", "Reset hunk")
          map("n", "<leader>gS", gs.stage_buffer, "Stage file")
          map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
        end,
      })

      -- Keymap to preview the current hunk (changes in the current section).
      vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", {})

      -- Keymap to toggle inline blame for the current line (shows author and commit).
      vim.keymap.set("n", "<leader>gt", ":Gitsigns toggle_current_line_blame<CR>", {})
    end
  },
  {
    -- Side-by-side diffs of the working tree, merge conflicts and file history.
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
    keys = {
      { "<leader>gv", "<Cmd>DiffviewOpen<CR>", desc = "Diff view (changes)" },
      { "<leader>gh", "<Cmd>DiffviewFileHistory %<CR>", desc = "This file's history" },
      { "<leader>gH", "<Cmd>DiffviewFileHistory<CR>", desc = "Repository history" },
      { "<leader>gq", "<Cmd>DiffviewClose<CR>", desc = "Close diff view" },
    },
  },
}
