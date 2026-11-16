return {
  {
    "hrsh7th/nvim-cmp",
    -- Loaded when completion is first needed instead of at startup.
    event = { "InsertEnter", "CmdlineEnter" },
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-nvim-lua",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "hrsh7th/cmp-buffer",
      "L3MON4D3/LuaSnip",
      -- Ready-made snippets for most languages (LuaSnip had none loaded).
      "rafamadriz/friendly-snippets",
      "saadparwaiz1/cmp_luasnip",
      "roobert/tailwindcss-colorizer-cmp.nvim",
      "onsails/lspkind.nvim",
    },
    config = function()
      -- Load required modules for autocompletion, snippet handling, and icons.
      local cmp = require("cmp")
      local lspkind = require("lspkind")
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()

      -- Keymaps to jump between snippet placeholders using Ctrl+L and Ctrl+J.
      vim.keymap.set({ "i", "s" }, "<C-L>", function()
        luasnip.jump(1)
      end, { silent = true })

      vim.keymap.set({ "i", "s" }, "<C-J>", function()
        luasnip.jump(-1)
      end, { silent = true })

      -- Main CMP setup configuration.
      cmp.setup({
        -- Defines how snippets are expanded in completion suggestions.
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },

        -- Configure bordered completion and documentation windows.
        window = {
          completion = cmp.config.window.bordered({
            winhighlight = "Normal:Normal,FloatBorder:FloatBorder,CursorLine:Visual,Search:None",
          }),
          documentation = cmp.config.window.bordered(),
        },

        -- Define key mappings for CMP navigation and confirmation.
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),     -- Scroll documentation up
          ["<C-f>"] = cmp.mapping.scroll_docs(4),      -- Scroll documentation down
          ["<C-Space>"] = cmp.mapping.complete(),      -- Manually trigger completion
          ["<C-e>"] = cmp.mapping.abort(),             -- Close completion window
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirm selection with Enter

          -- Tab and Shift-Tab navigate through completion items or snippets.
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),

        -- Define completion sources such as LSP, LuaSnip, and buffer.
        sources = cmp.config.sources({
          { name = "lazydev", group_index = 0 }, -- require("...") paths in Neovim Lua
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "nvim_lua" },
          { name = "path" },
          { name = "buffer" },
        }),

        -- Customize how items are displayed in the completion menu.
        formatting = {
          format = function(entry, vim_item)
            -- Add icons and labels using lspkind.
            vim_item = lspkind.cmp_format({
              mode = "symbol_text",
              maxwidth = 50,
              ellipsis_char = "...",
              menu = {
                buffer = "[Buffer]",
                nvim_lsp = "[LSP]",
                nvim_lua = "[Lua]",
                luasnip = "[Snip]",
                path = "[Path]",
                lazydev = "[Lazy]",
                latex_symbols = "[Latex]",
              },
            })(entry, vim_item)

            -- Add TailwindCSS color preview integration.
            vim_item = require("tailwindcss-colorizer-cmp").formatter(entry, vim_item)
            return vim_item
          end,
        },

        -- Enable completion only when not inside comments or command mode.
        enabled = function()
          local context = require("cmp.config.context")
          if vim.api.nvim_get_mode().mode == "c" then
            return true
          else
            return not context.in_treesitter_capture("comment")
                and not context.in_syntax_group("Comment")
          end
        end,
      })

      -- Enable CMP for search modes ("/" and "?") using buffer source.
      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = "buffer" },
        },
      })

      -- Enable CMP for command-line mode (":") with path and command sources.
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources(
          { { name = "path" } },
          { { name = "cmdline" } }
        ),
      })
    end,
  },
}

