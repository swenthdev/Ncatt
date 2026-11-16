return {
  -- Adds Telescope UI select extension for better selection menus.
  {
    "nvim-telescope/telescope-ui-select.nvim",
  },

  {
    -- Main Telescope plugin for fuzzy finding files, buffers, text, etc.
    "nvim-telescope/telescope.nvim",
    -- The newest release (0.1.5 dated from 2023).
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- Native fzf sorter: faster and better ranking on big trees.
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },

    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")

      -- Telescope setup with improved dropdown theme and UI select integration.
      telescope.setup({
        defaults = {
          prompt_prefix = "  ", -- Search icon
          selection_caret = "  ", -- Cursor marker
          path_display = { "smart" },
          layout_config = {
            horizontal = { preview_width = 0.55 },
          },
          sorting_strategy = "ascending",
          layout_strategy = "flex",
          file_ignore_patterns = { "node_modules", ".git/", "venv" },
        },

        pickers = {
          find_files = {
            theme = "dropdown",
            previewer = false,
          },
          oldfiles = {
            theme = "dropdown",
            previewer = false,
          },
        },

        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({
              winblend = 10, -- Adds slight transparency
              previewer = false,
            }),
          },
        },
      })

      -- Load Telescope UI select extension.
      telescope.load_extension("ui-select")
      pcall(telescope.load_extension, "fzf")

      -- Keymaps for quick access to Telescope pickers.
      -- Normal search (from the project directory)
      vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Find files (cwd)" })
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep (cwd)" })
      vim.keymap.set("n", "<leader><leader>", builtin.oldfiles, { desc = "Recent files" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Find help" })
      vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "Find keymaps" })
      vim.keymap.set("n", "<leader>fx", builtin.diagnostics, { desc = "Find diagnostics" })
      vim.keymap.set("n", "<leader>fp", builtin.resume, { desc = "Reopen last picker" })
      vim.keymap.set("n", "<leader>f/", builtin.current_buffer_fuzzy_find, { desc = "Search in this file" })
      vim.keymap.set("n", "<leader>fG", builtin.git_status, { desc = "Git changed files" })
      vim.keymap.set("n", "<leader>fs", builtin.grep_string, { desc = "Search word under cursor" })

      -- Search from the filesystem root (/)
      vim.keymap.set("n", "<leader>fr", function()
        builtin.find_files({
          prompt_title = "  Find Files (root /)",
          cwd = "/",
          hidden = true,
          no_ignore = true,
          file_ignore_patterns = { "^proc/", "^sys/", "^dev/", "^run/", "%.sock$" },
        })
      end, { desc = "Find files from /" })

      vim.keymap.set("n", "<leader>fR", function()
        builtin.live_grep({
          prompt_title = "  Grep (root /)",
          cwd = "/",
          additional_args = { "--no-ignore", "--hidden" },
        })
      end, { desc = "Live grep from /" })

      -- Search from the current file's folder
      vim.keymap.set("n", "<leader>fc", function()
        local file_dir = vim.fn.expand("%:p:h")
        if file_dir == "" then file_dir = vim.fn.getcwd() end
        builtin.find_files({
          prompt_title = "  Files near current file",
          cwd = file_dir,
          hidden = true,
        })
      end, { desc = "Find files from current file dir" })
    end,
  },
}

