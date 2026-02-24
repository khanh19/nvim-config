return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      -- Debug UI
      {
        "rcarriga/nvim-dap-ui",
        dependencies = { "nvim-neotest/nvim-nio" },
        keys = {
          { "<leader>Du", function() require("dapui").toggle({}) end, desc = "Toggle DAP UI" },
          { "<leader>De", function() require("dapui").eval() end, desc = "DAP Eval", mode = { "n", "v" } },
        },
        opts = {},
        config = function(_, opts)
          local dap = require("dap")
          local dapui = require("dapui")
          dapui.setup(opts)
          -- Auto open/close UI
          dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open({}) end
          dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close({}) end
          dap.listeners.before.event_exited["dapui_config"] = function() dapui.close({}) end
        end,
      },
      -- Virtual text for variables
      { "theHamsta/nvim-dap-virtual-text", opts = {} },
      -- Mason DAP installer
      {
        "jay-babu/mason-nvim-dap.nvim",
        dependencies = { "williamboman/mason.nvim" },
        cmd = { "DapInstall", "DapUninstall" },
        opts = {
          ensure_installed = { "python", "codelldb", "delve", "node2" },
          automatic_installation = true,
          handlers = {},
        },
      },
      -- Python debugger
      {
        "mfussenegger/nvim-dap-python",
        keys = {
          { "<leader>Dpt", function() require("dap-python").test_method() end, desc = "Debug Python test method" },
          { "<leader>Dpc", function() require("dap-python").test_class() end, desc = "Debug Python test class" },
        },
        config = function()
          local python_path = "python3"
          local ok = pcall(function()
            local registry = require("mason-registry")
            local InstallLocation = require("mason-core.installer.InstallLocation")
            if registry.is_installed("debugpy") then
              local pkg_path = InstallLocation.global():package("debugpy")
              python_path = pkg_path .. "/venv/bin/python"
            end
          end)
          require("dap-python").setup(python_path)
        end,
      },
      -- Go debugger
      {
        "leoluz/nvim-dap-go",
        keys = {
          { "<leader>Dgt", function() require("dap-go").debug_test() end, desc = "Debug Go test" },
          { "<leader>Dgl", function() require("dap-go").debug_last() end, desc = "Debug Go last test" },
        },
        opts = {},
      },
    },
    keys = {
      { "<leader>Db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      { "<leader>DB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end, desc = "Conditional breakpoint" },
      { "<leader>Dc", function() require("dap").continue() end, desc = "Continue / Start" },
      { "<leader>Di", function() require("dap").step_into() end, desc = "Step into" },
      { "<leader>Do", function() require("dap").step_over() end, desc = "Step over" },
      { "<leader>DO", function() require("dap").step_out() end, desc = "Step out" },
      { "<leader>Dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
      { "<leader>Dl", function() require("dap").run_last() end, desc = "Run last" },
      { "<leader>Dt", function() require("dap").terminate() end, desc = "Terminate" },
      { "<F5>", function() require("dap").continue() end, desc = "Debug: Continue" },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug: Step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug: Step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Debug: Step out" },
    },
    config = function()
      -- Breakpoint icons
      vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DiagnosticError" })
      vim.fn.sign_define("DapBreakpointCondition", { text = "", texthl = "DiagnosticWarn" })
      vim.fn.sign_define("DapLogPoint", { text = "", texthl = "DiagnosticInfo" })
      vim.fn.sign_define("DapStopped", { text = "", texthl = "DiagnosticOk", linehl = "DapStoppedLine" })
      vim.fn.sign_define("DapBreakpointRejected", { text = "", texthl = "DiagnosticError" })
    end,
  },
}
