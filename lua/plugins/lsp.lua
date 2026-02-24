return {
  -- ── Mason: auto-install LSP servers, linters, formatters ──
  {
    "williamboman/mason.nvim",
    lazy = false,
    priority = 100,
    cmd = "Mason",
    keys = { { "<leader>lm", "<cmd>Mason<cr>", desc = "Mason installer" } },
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  -- ── Bridge mason ↔ lspconfig ──────────────────────────────
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    dependencies = { "williamboman/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "ts_ls", "html", "cssls", "tailwindcss", "eslint", "emmet_ls",
          "pyright", "lua_ls", "gopls", "rust_analyzer", "clangd", "jdtls",
          "jsonls", "yamlls", "taplo", "dockerls", "bashls",
        },
        automatic_installation = true,
      })
    end,
  },

  -- ── LSP Config ─────────────────────────────────────────────
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      { "j-hui/fidget.nvim", lazy = false, opts = {} },
      { "folke/neodev.nvim", lazy = false, opts = {} },
    },
    config = function()
      -- Diagnostic appearance
      vim.diagnostic.config({
        virtual_text = {
          prefix = "●",
          source = "if_many",
        },
        float = {
          border = "rounded",
          source = "always",
          header = "",
          prefix = "",
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      -- Diagnostic signs in gutter
      local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
      end

      -- LSP keymaps (only active when LSP attaches)
      local on_attach = function(client, bufnr)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        -- Navigation
        map("n", "gd", "<cmd>Telescope lsp_definitions<cr>", "Go to definition")
        map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
        map("n", "gr", "<cmd>Telescope lsp_references<cr>", "Find references")
        map("n", "gi", "<cmd>Telescope lsp_implementations<cr>", "Go to implementation")
        map("n", "gt", "<cmd>Telescope lsp_type_definitions<cr>", "Go to type definition")

        -- Information
        map("n", "K", vim.lsp.buf.hover, "Hover documentation")
        map("n", "<leader>ls", vim.lsp.buf.signature_help, "Signature help")
        map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")

        -- Actions
        map("n", "<leader>la", vim.lsp.buf.code_action, "Code action")
        map("n", "<leader>lr", vim.lsp.buf.rename, "Rename symbol")
        map("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")

        -- Workspace
        map("n", "<leader>lwa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
        map("n", "<leader>lwr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
        map("n", "<leader>lwl", function()
          print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, "List workspace folders")

        -- Diagnostics
        map("n", "<leader>ld", "<cmd>Telescope diagnostics bufnr=0<cr>", "Buffer diagnostics")
        map("n", "<leader>lD", "<cmd>Telescope diagnostics<cr>", "Workspace diagnostics")

        -- Inlay hints (Neovim 0.10+)
        if client.supports_method and client.supports_method("textDocument/inlayHint") and vim.lsp.inlay_hint then
          map("n", "<leader>lh", function()
            pcall(function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
            end)
          end, "Toggle inlay hints")
        end

        -- Highlight references under cursor
        if client.supports_method and client.supports_method("textDocument/documentHighlight") then
          local highlight_augroup = vim.api.nvim_create_augroup("LspHighlight", { clear = false })
          vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
            group = highlight_augroup,
            buffer = bufnr,
            callback = vim.lsp.buf.document_highlight,
          })
          vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
            group = highlight_augroup,
            buffer = bufnr,
            callback = vim.lsp.buf.clear_references,
          })
        end
      end

      -- Capabilities (from nvim-cmp)
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)
      capabilities.textDocument.foldingRange = {
        dynamicRegistration = false,
        lineFoldingOnly = true,
      }

      -- Default handler for all servers
      local lspconfig = require("lspconfig")
      local mason_lspconfig = require("mason-lspconfig")

      mason_lspconfig.setup_handlers({
        -- Default handler
        function(server_name)
          lspconfig[server_name].setup({
            on_attach = on_attach,
            capabilities = capabilities,
          })
        end,

        -- Custom: Lua
        ["lua_ls"] = function()
          lspconfig.lua_ls.setup({
            on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              Lua = {
                workspace = { checkThirdParty = false },
                telemetry = { enable = false },
                diagnostics = { globals = { "vim" } },
                completion = { callSnippet = "Replace" },
              },
            },
          })
        end,

        -- Custom: Python
        ["pyright"] = function()
          lspconfig.pyright.setup({
            on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              python = {
                analysis = {
                  typeCheckingMode = "basic",
                  autoSearchPaths = true,
                  useLibraryCodeForTypes = true,
                },
              },
            },
          })
        end,

        -- Custom: TypeScript
        ["ts_ls"] = function()
          lspconfig.ts_ls.setup({
            on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              typescript = {
                inlayHints = {
                  includeInlayParameterNameHints = "all",
                  includeInlayFunctionParameterTypeHints = true,
                  includeInlayVariableTypeHints = true,
                },
              },
            },
          })
        end,

        -- Custom: Go
        ["gopls"] = function()
          lspconfig.gopls.setup({
            on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              gopls = {
                analyses = {
                  unusedparams = true,
                  shadow = true,
                },
                staticcheck = true,
                gofumpt = true,
              },
            },
          })
        end,

        -- Custom: Rust
        ["rust_analyzer"] = function()
          lspconfig.rust_analyzer.setup({
            on_attach = on_attach,
            capabilities = capabilities,
            settings = {
              ["rust-analyzer"] = {
                checkOnSave = { command = "clippy" },
                cargo = { allFeatures = true },
              },
            },
          })
        end,

        -- Custom: C/C++
        ["clangd"] = function()
          lspconfig.clangd.setup({
            on_attach = on_attach,
            capabilities = vim.tbl_extend("force", capabilities, {
              offsetEncoding = { "utf-16" },
            }),
          })
        end,
      })
    end,
  },

  -- ── Breadcrumbs / navic ────────────────────────────────────
  {
    "SmiteshP/nvim-navic",
    opts = {
      lsp = { auto_attach = true },
      highlight = true,
    },
  },
}
