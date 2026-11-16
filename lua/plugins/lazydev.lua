-- lazydev.nvim replaces neodev.nvim (archived by its own author in favor of
--     this plugin). It gives the Lua LSP proper types/completion for Neovim's
--     API and installed plugins, and automatically fixes lspconfig's workspace
--     library setup for lua_ls -- so the manual workspace.library/checkThirdParty
--     override that used to live in lsp-config.lua's lua_ls settings is no
--     longer needed.
return {
  "folke/lazydev.nvim",
  ft = "lua",
  opts = {
    library = {
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    },
  },
}
