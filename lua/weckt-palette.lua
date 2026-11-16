-- Catppuccin palette of the active weckt flavour
--     (vim.g.weckt_colorscheme, written to flavor.lua by weckt-theme).
--     Keys are resolved on every access, so the table is always current.

-- Hardcoded Catppuccin Mocha, used if the plugins are not available yet.
local fallback = {
  rosewater = "#f5e0dc", flamingo = "#f2cdcd", pink = "#f5c2e7", mauve = "#cba6f7",
  red = "#f38ba8", maroon = "#eba0ac", peach = "#fab387", yellow = "#f9e2af",
  green = "#a6e3a1", teal = "#94e2d5", sky = "#89dceb", sapphire = "#74c7ec",
  blue = "#89b4fa", lavender = "#b4befe", text = "#cdd6f4", subtext1 = "#bac2de",
  subtext0 = "#a6adc8", overlay2 = "#9399b2", overlay1 = "#7f849c", overlay0 = "#6c7086",
  surface2 = "#585b70", surface1 = "#45475a", surface0 = "#313244", base = "#1e1e2e",
  mantle = "#181825", crust = "#11111b",
}

local function build()
  local scheme = vim.g.weckt_colorscheme or "catppuccin-mocha"
  -- Any other scheme (e.g. a stale flavor.lua) follows the background.
  local flavour = scheme:match("^catppuccin%-(%a+)$")
    or (vim.o.background == "light" and "latte" or "mocha")
  local ok, p = pcall(function()
    return require("catppuccin.palettes").get_palette(flavour)
  end)
  if ok and type(p) == "table" then
    return p
  end
  return fallback
end

return setmetatable({}, {
  __index = function(_, key)
    return build()[key]
  end,
  __pairs = function()
    return pairs(build())
  end,
})
