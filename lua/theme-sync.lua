-- weckt: every component follows a colorscheme change, including the live
--     Mocha <-> Latte switch weckt-theme sends to a running nvim.
--
-- Several plugins work their colours out once (at setup, or only when a group
-- "is not defined yet"), so after a live switch they kept pieces of the old
-- theme: the bufferline tabs and their file icons, lualine, the staged git
-- signs, which-key's icons, the indent guides' whitespace and the
-- notifications. Measured by comparing every highlight group of a nvim
-- switched live with one started in the new theme: 139 groups differed.
--
-- Plugins register a refresher with `on(name, fn, order)`; after each
-- ColorScheme (once the other ColorScheme handlers ran) the refreshers run
-- in order. Plugins that are not loaded are skipped, never loaded by this.

local M = { refreshers = {} }

function M.on(name, fn, order)
  for i, r in ipairs(M.refreshers) do
    if r.name == name then
      table.remove(M.refreshers, i)
      break
    end
  end
  table.insert(M.refreshers, { name = name, fn = fn, order = order or 50 })
  table.sort(M.refreshers, function(a, b) return a.order < b.order end)
end

-- clear groups whose name matches a Lua pattern, so a plugin that only
-- derives "missing" groups derives them again
local function clear_groups(pattern)
  for name, _ in pairs(vim.api.nvim_get_hl(0, {})) do
    if name:match(pattern) then
      vim.api.nvim_set_hl(0, name, {})
    end
  end
end

local function loaded(mod)
  return package.loaded[mod] ~= nil
end

-- file icons: the light and dark icon sets differ (dark-theme colours are
-- too pale on Latte)
M.on("devicons", function()
  if loaded("nvim-web-devicons") then
    require("nvim-web-devicons").refresh()
  end
end, 10)

-- gitsigns derives the staged signs only when they are not defined yet
M.on("gitsigns", function()
  if loaded("gitsigns.highlight") then
    clear_groups("^GitSigns.*Staged")
    require("gitsigns.highlight").setup_highlights()
  end
end, 20)

-- which-key links its icon colours with `default = true`, which never
-- replaces the links made under the previous theme: link them again
M.on("which-key", function()
  if loaded("which-key.colors") then
    local wk = require("which-key.colors")
    for k, v in pairs(wk.colors) do
      if k:find("^Icon") then
        -- what which-key ends up with at startup: mini.icons' colour when
        -- it is defined, its own default link otherwise
        local mini = "MiniIcons" .. k:gsub("^Icon", "")
        local has_mini = not vim.tbl_isempty(vim.api.nvim_get_hl(0, { name = mini, link = true }))
        vim.api.nvim_set_hl(0, "WhichKey" .. k, { link = has_mini and mini or v })
      end
    end
  end
end, 30)

-- indent guides: the whitespace group is derived once
M.on("ibl", function()
  if loaded("ibl.highlights") then
    clear_groups("^IblWhitespace$")
    clear_groups("^@ibl%.whitespace")
    require("ibl.highlights").setup()
    pcall(function() require("ibl").refresh_all() end)
  end
end, 40)

function M.run()
  for _, r in ipairs(M.refreshers) do
    local ok, err = pcall(r.fn)
    if not ok then
      vim.notify(("theme-sync: %s: %s"):format(r.name, err), vim.log.levels.WARN)
    end
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("weckt-theme-sync", { clear = true }),
  -- scheduled: after every other ColorScheme handler (gitsigns, ibl,
  -- which-key, bufferline) has run
  callback = function() vim.schedule(M.run) end,
})

return M
