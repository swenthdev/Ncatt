-- conform.nvim replaces none-ls for formatting: one formatter list per
--     filetype, the LSP's formatter as a fallback, and no formatting on save
--     unless it is switched on (<leader>uf), so editing someone else's file
--     never rewrites it. mason-tool-installer installs the formatters (none-ls
--     expected stylua and prettier, which were never installed).
return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = { "ConformInfo", "FormatToggle" },
    keys = {
      {
        "<leader>gf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = { "n", "v" },
        desc = "Format file or selection",
      },
      { "<leader>uf", "<Cmd>FormatToggle<CR>", desc = "Toggle format on save" },
    },
    config = function()
      local conform = require("conform")
      conform.setup({
        formatters_by_ft = {
          lua = { "stylua" },
          javascript = { "prettier" },
          javascriptreact = { "prettier" },
          typescript = { "prettier" },
          typescriptreact = { "prettier" },
          vue = { "prettier" },
          svelte = { "prettier" },
          css = { "prettier" },
          scss = { "prettier" },
          html = { "prettier" },
          json = { "prettier" },
          jsonc = { "prettier" },
          yaml = { "prettier" },
          markdown = { "prettier" },
          graphql = { "prettier" },
          python = { "ruff_organize_imports", "ruff_format" },
          go = { "goimports", "gofmt" },
          rust = { "rustfmt" },
          c = { "clang-format" },
          cpp = { "clang-format" },
          sh = { "shfmt" },
          bash = { "shfmt" },
          zsh = { "shfmt" },
          qml = { "qmlformat" },
          toml = { "taplo" },
        },
        formatters = {
          -- qmlformat ships with Qt, outside $PATH.
          qmlformat = { command = "/usr/lib/qt6/bin/qmlformat" },
          -- Two-space indent like the rest of this config.
          shfmt = { prepend_args = { "-i", "2", "-ci" } },
        },
        format_on_save = function(bufnr)
          if not vim.g.format_on_save or vim.b[bufnr].disable_autoformat then
            return nil
          end
          return { timeout_ms = 800, lsp_format = "fallback" }
        end,
      })

      vim.g.format_on_save = vim.g.format_on_save or false
      vim.api.nvim_create_user_command("FormatToggle", function()
        vim.g.format_on_save = not vim.g.format_on_save
        vim.notify("Format on save " .. (vim.g.format_on_save and "on" or "off"), vim.log.levels.INFO, { title = "conform" })
      end, { desc = "Toggle format on save" })
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    event = "VeryLazy",
    opts = {
      ensure_installed = {
        "stylua",       -- Lua
        "prettier",     -- JS/TS, CSS, HTML, JSON, YAML, Markdown
        "ruff",         -- Python (format + imports)
        "goimports",    -- Go imports
        "shfmt",        -- Shell
        "clang-format", -- C / C++
        "shellcheck",   -- Shell linting, used by bashls
      },
      run_on_start = true,
      start_delay = 3000, -- after startup, so the first screen stays fast
    },
  },
}
