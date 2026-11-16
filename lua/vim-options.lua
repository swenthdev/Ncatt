-- Use spaces instead of tabs for indentation.
vim.cmd("set expandtab")

-- Number of spaces a <Tab> in the file counts for.
vim.cmd("set tabstop=2")

-- Number of spaces used when pressing <Tab> or <BS> in insert mode.
vim.cmd("set softtabstop=2")

-- Number of spaces used for each indentation step (>> / <<).
vim.cmd("set shiftwidth=2")

-- Set <Space> as the leader key for custom keymaps.
vim.g.mapleader = " "

-- Default background before flavor.lua (system theme sync) loads, or if it's
--     missing. "vim.g.background" isn't a real option -- it's just an unrelated
--     global variable -- so this never actually reached catppuccin before.
vim.opt.background = "light"

-- Disable swap file creation (prevents clutter and conflicts in version-controlled projects).
vim.opt.swapfile = false

-- Split-pane navigation with Ctrl + hjkl is set up in
--     plugins/nvim-tmux-navigation.lua instead (loads after this file and
--     would silently override these same keys anyway; that plugin already
--     falls back to plain :wincmd navigation when not inside tmux).

-- Clear search highlights with <leader>h.
vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')

-- Enable absolute line numbers in the gutter.
vim.wo.number = true


-- Keep the sign column open so git signs and diagnostics don't shift the text.
vim.opt.signcolumn = "yes"

-- Yank and paste through the system clipboard (wl-clipboard on Wayland),
--     so text copied in nvim shows up in weckt's clipboard history.
vim.opt.clipboard = "unnamedplus"

-- Persistent undo: undo history survives closing the file.
vim.opt.undofile = true

-- Case-insensitive search, unless the pattern has an uppercase letter.
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Live preview of :s substitutions in a split.
vim.opt.inccommand = "split"

-- Keep a few lines of context above and below the cursor.
vim.opt.scrolloff = 8

-- New splits open to the right and below.
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Faster CursorHold (git blame, LSP highlights) and a shorter wait for
--     key sequences (which-key shows its popup after this delay).
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- Show tabs and trailing spaces.
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Briefly highlight yanked text.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("weckt-yank", { clear = true }),
  callback = function()
    (vim.hl or vim.highlight).on_yank({ timeout = 180 })
  end,
})

-- Reopen a file at the line where it was last edited.
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("weckt-last-place", { clear = true }),
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local lines = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= lines and vim.bo[args.buf].filetype ~= "gitcommit" then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Move the selected lines up and down (keeps the selection and indent).
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })

-- Stay in visual mode after indenting.
vim.keymap.set("v", "<", "<gv", { desc = "Indent left" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right" })

-- Save with Ctrl+S in any mode.
vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<Cmd>w<CR><Esc>", { desc = "Save file" })

-- Buffers: next/previous and close.
vim.keymap.set("n", "<S-l>", "<Cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bd", "<Cmd>bdelete<CR>", { desc = "Close buffer" })

-- Leave terminal mode with Esc Esc.
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
