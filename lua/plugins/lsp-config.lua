return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    config = function()
      -- Sets up Mason with a rounded border and custom icons for package states.
      require("mason").setup({
        ui = {
          border = "rounded",
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      })
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      -- List of LSP servers Mason should install automatically.
      ensure_installed = {
        -- Web / scripting languages.
        "ts_ls",         -- TypeScript / JavaScript
        "html",          -- HTML
        "cssls",         -- CSS
        "jsonls",        -- JSON

        -- Systems / compiled languages.
        "jdtls",         -- Java
        "rust_analyzer", -- Rust
        "gopls",         -- Go
        "clangd",        -- C / C++
        -- asm_lsp is left out: Mason builds it with cargo, which most
        -- machines lack (the install failed with "failed to install asm_lsp")

        -- Scripting / interpreted languages.
        "pyright",       -- Python
        "intelephense",  -- PHP
        "bashls",        -- Bash / Shell

        -- Config / infrastructure languages.
        "yamlls",        -- YAML
        "dockerls",      -- Dockerfile
        "sqlls",         -- SQL
        "taplo",         -- TOML (Cargo.toml, pyproject.toml, etc.)
        "terraformls",   -- Terraform / HCL

        -- Markup / documentation formats.
        "marksman",      -- Markdown (links, headings, references)
        "lemminx",       -- XML / SVG / Maven POM / Spring XML

        -- Editor tooling.
        "lua_ls",        -- Lua (Neovim config)
      },
      -- `automatic_enable` (on by default) calls vim.lsp.enable() for every
      --     server Mason installed. qmlls is not a Mason package (it ships
      --     with Qt); it is enabled by hand below.
    },
  },
  {
    "neovim/nvim-lspconfig",
    -- Loaded with the first file instead of at startup (faster dashboard).
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      -- JSON/YAML schemas (package.json, tsconfig, GitHub workflows,
      --     docker-compose, ...) for jsonls and yamlls.
      "b0o/SchemaStore.nvim",
    },
    config = function()
      -- Adds completion capabilities from nvim-cmp to all LSP servers.
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Custom configuration for Lua LSP to recognize Neovim globals.
      --     lazydev.nvim (plugins/lazydev.lua) handles the workspace library.
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            hint = { enable = true },
            telemetry = { enable = false },
          },
        },
      })

      -- Schemas for JSON and YAML files.
      local schemastore = require("schemastore")
      vim.lsp.config("jsonls", {
        settings = {
          json = { schemas = schemastore.json.schemas(), validate = { enable = true } },
        },
      })
      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            schemaStore = { enable = false, url = "" }, -- SchemaStore.nvim provides them
            schemas = schemastore.yaml.schemas(),
          },
        },
      })

      -- Inlay hints for Go and Rust (toggle them with <leader>uh).
      vim.lsp.config("gopls", {
        settings = {
          gopls = {
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
          },
        },
      })

      -- QML (Quickshell, weckt's shell): qmlls ships with qt6-declarative,
      --     outside $PATH. Quickshell writes a .qmlls.ini next to the shell
      --     with its import paths, so its types resolve too.
      local qmlls = "/usr/lib/qt6/bin/qmlls"
      if vim.fn.executable(qmlls) == 1 then
        vim.lsp.config("qmlls", { cmd = { qmlls } })
        vim.lsp.enable("qmlls")
      end

      -- Diagnostics: signs with icons, inline text only for the worst
      --     problems, nothing updated while typing (less noise).
      vim.diagnostic.config({
        virtual_text = { prefix = "●", spacing = 2 },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.INFO] = " ",
            [vim.diagnostic.severity.HINT] = " ",
          },
        },
        update_in_insert = false,
        underline = true,
        severity_sort = true,
        float = { border = "rounded", source = true },
      })

      -- Buffer-local keymaps once a server attaches. The old global ones
      --     (<leader>gd/gr/ca/rn, K) are kept; Neovim's own defaults (grn,
      --     gra, grr, gri, gO, [d, ]d) also work.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("weckt-lsp-attach", { clear = true }),
        callback = function(event)
          local map = function(keys, func, desc, mode)
            vim.keymap.set(mode or "n", keys, func, { buffer = event.buf, desc = desc })
          end
          local telescope = require("telescope.builtin")

          map("K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Hover documentation")
          map("gd", telescope.lsp_definitions, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gi", telescope.lsp_implementations, "Go to implementation")
          map("gy", telescope.lsp_type_definitions, "Go to type definition")
          map("<leader>gd", vim.lsp.buf.definition, "Go to definition")
          map("<leader>gr", telescope.lsp_references, "References")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "v" })
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>fd", telescope.lsp_document_symbols, "Document symbols")
          map("<leader>fw", telescope.lsp_dynamic_workspace_symbols, "Workspace symbols")
          map("<leader>e", vim.diagnostic.open_float, "Line diagnostics")
          map("<C-k>", function() vim.lsp.buf.signature_help({ border = "rounded" }) end, "Signature help", "i")

          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client:supports_method("textDocument/inlayHint") then
            map("<leader>uh", function()
              local on = vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf })
              vim.lsp.inlay_hint.enable(not on, { bufnr = event.buf })
            end, "Toggle inlay hints")
          end

          -- Highlight the other uses of the symbol under the cursor.
          if client and client:supports_method("textDocument/documentHighlight") then
            local group = vim.api.nvim_create_augroup("weckt-lsp-highlight-" .. event.buf, { clear = true })
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
              group = group,
              buffer = event.buf,
              callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufLeave" }, {
              group = group,
              buffer = event.buf,
              callback = vim.lsp.buf.clear_references,
            })
          end
        end,
      })
    end,
  },
}
