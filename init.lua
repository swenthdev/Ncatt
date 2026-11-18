local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("vim-options")

-- weckt: every component follows colorscheme changes (lua/theme-sync.lua)
require("theme-sync")

-- weckt-theme writes this file with vim.o.background / vim.g.weckt_colorscheme
-- on every theme change. Must run before lazy.setup() so plugins see it.
local flavor_file = vim.fn.stdpath("config") .. "/flavor.lua"
if vim.fn.filereadable(flavor_file) == 1 then
  dofile(flavor_file)
end

require("lazy").setup("plugins", {
  -- Colorscheme for the Lazy window while plugins install on a first start.
  install = { colorscheme = { "catppuccin" } },
  ui = { border = "rounded" },
  -- Check for plugin updates in the background; :Lazy shows them.
  checker = { enabled = true, notify = false },
  -- Editing a plugin spec reloads it without a message on every save.
  change_detection = { notify = false },
  -- No plugin here needs luarocks (silences its :checkhealth errors).
  rocks = { enabled = false },
  performance = {
    rtp = {
      -- Built-in plugins nobody here uses; skipping them speeds up startup.
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
})

-- weckt-theme writes flavor.lua with the active theme's colorscheme. A stale
-- flavor.lua naming a scheme that is no longer installed falls back to
-- Catppuccin (it follows vim.o.background: Mocha or Latte).
-- Without weckt (or a stale flavor.lua), "catppuccin" follows vim.o.background.
if not pcall(vim.cmd.colorscheme, vim.g.weckt_colorscheme or "catppuccin") then
  pcall(vim.cmd.colorscheme, "catppuccin")
end

vim.cmd([[set noshowmode]])

vim.opt.cursorline = true

local function set_cursorline_nr()
  local palette = require("weckt-palette")
  vim.api.nvim_set_hl(0, "CursorLineNr", { fg = palette.mauve, bg = "NONE", bold = true })
end
set_cursorline_nr()
vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = set_cursorline_nr })

vim.tbl_islist = vim.islist
