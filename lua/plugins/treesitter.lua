return {
  -- Treesitter provides advanced syntax highlighting and code parsing using incremental parsing.
  {
    "nvim-treesitter/nvim-treesitter",
    -- The upstream repo was archived (Apr 2026) after a full, incompatible
    --     rewrite landed on its "main" branch (ensure_installed/highlight.enable
    --     were removed there). "master" is the old API this config below uses,
    --     kept available and frozen for backward compatibility -- pin it
    --     explicitly so a future install never silently resolves to "main".
    branch = "master",
    build = ":TSUpdate", -- Automatically updates parsers when installed
    config = function()
      -- Load Treesitter configuration.
      local config = require("nvim-treesitter.configs")

      -- Markdown fences tagged ```sh/```shell/```zsh need to resolve to the
      --     "bash" parser (there's no separate one). Core's injection resolver
      --     looks these up through vim.treesitter.language.get_lang(), which is
      --     empty unless something registers the alias -- the plugin's own
      --     (now unused, see queries/markdown/injections.scm) injections.scm
      --     used to handle this via a custom directive.
      vim.treesitter.language.register("bash", { "sh", "shell", "zsh" })
      -- QML files use the qmljs grammar.
      vim.treesitter.language.register("qmljs", { "qml" })

      config.setup({
        -- List of languages to install Treesitter parsers for.
        ensure_installed = {
          "c", "lua", "vim", "vimdoc", "query", "elixir", "heex", "javascript",
          "html", "json", "typescript", "tsx", "yaml", "css", "markdown",
          "markdown_inline", "graphql", "c_sharp", "csv", "dockerfile", "dot",
          "gitignore", "go", "python", "sql", "xml",
          -- weckt: languages of this desktop and its tooling.
          "bash", "cpp", "rust", "gomod", "gosum", "java", "php", "toml",
          "regex", "diff", "gitcommit", "git_rebase", "jsonc", "luadoc",
          "make", "cmake", "ini", "scss", "qmljs", "hyprlang",
        },

        -- Automatically install missing parsers when opening a file.
        auto_install = true,

        -- Enables syntax highlighting.
        highlight = { enable = true },

        -- Enables automatic indentation based on syntax tree.
        indent = { enable = true },
      })
    end
  },

  -- Plugin for automatically closing and renaming HTML/XML tags using Treesitter context.
  {
    "windwp/nvim-ts-autotag",
    config = function()
      -- Load and configure nvim-ts-autotag.
      require('nvim-ts-autotag').setup({
        opts = {
          enable_close = true,        -- Automatically close tags
          enable_rename = true,       -- Automatically rename paired tags
          enable_close_on_slash = false, -- Disable auto-close on self-closing slash
        },

        -- Per-filetype settings to control tag behavior in different languages.
        per_filetype = {
          ["html"] = { enable_close = true, enable_rename = true },
          ["astro"] = { enable_close = true, enable_rename = true },
          ["glimmer"] = { enable_close = true, enable_rename = true },
          ["handlebars"] = { enable_close = true, enable_rename = true },
          ["javascript"] = { enable_close = true, enable_rename = true },
          ["jsx"] = { enable_close = true, enable_rename = true },
          ["markdown"] = { enable_close = true, enable_rename = true },
          ["php"] = { enable_close = true, enable_rename = true },
          ["rescript"] = { enable_close = true, enable_rename = true },
          ["svelte"] = { enable_close = true, enable_rename = true },
          ["tsx"] = { enable_close = true, enable_rename = true },
          ["twig"] = { enable_close = true, enable_rename = true },
          ["typescript"] = { enable_close = true, enable_rename = true },
          ["vue"] = { enable_close = true, enable_rename = true },
          ["xml"] = { enable_close = true, enable_rename = true },
        }
      })
    end
  }
}

