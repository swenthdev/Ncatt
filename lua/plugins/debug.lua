-- Debugging (DAP): breakpoints, stepping, variables and a REPL, with an
--     automatic UI. Loads on the first debug key, and Mason installs the
--     adapters then: delve (Go), debugpy (Python), codelldb (C/C++/Rust)
--     and js-debug (Node/JS/TS).
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
      "williamboman/mason.nvim",
      "jay-babu/mason-nvim-dap.nvim",
    },
    keys = {
      { "<F5>", function() require("dap").continue() end, desc = "Debug: start / continue" },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug: step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug: step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Debug: step out" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      {
        "<leader>dB",
        function() require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: ")) end,
        desc = "Conditional breakpoint",
      },
      { "<leader>dc", function() require("dap").run_to_cursor() end, desc = "Run to cursor" },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Debug REPL" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Debug UI" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Stop debugging" },
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")

      require("mason-nvim-dap").setup({
        ensure_installed = { "delve", "python", "codelldb", "js" },
        automatic_installation = true,
        handlers = {}, -- the default adapter + launch configs for each one
      })

      dapui.setup()
      require("nvim-dap-virtual-text").setup({})

      -- The UI opens with a session and closes when it ends.
      dap.listeners.after.event_initialized["weckt-dapui"] = function() dapui.open() end
      dap.listeners.before.event_terminated["weckt-dapui"] = function() dapui.close() end
      dap.listeners.before.event_exited["weckt-dapui"] = function() dapui.close() end

      vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "●", texthl = "DiagnosticWarn" })
      vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
    end,
  },
}
