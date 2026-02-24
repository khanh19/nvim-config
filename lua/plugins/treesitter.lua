return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
      "windwp/nvim-ts-autotag",
    },
    config = function()
      local function setup()
        local ok, configs = pcall(require, "nvim-treesitter.configs")
        if not ok or not configs then return end
        configs.setup({
        ensure_installed = {
          "bash", "c", "cpp", "css", "dockerfile", "go", "gomod",
          "html", "java", "javascript", "json", "jsonc", "lua",
          "luadoc", "luap", "markdown", "markdown_inline", "python",
          "regex", "ruby", "rust", "scss", "sql", "toml", "tsx",
          "typescript", "vim", "vimdoc", "yaml", "xml", "zig",
        },
        auto_install = true,
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true },
        -- Auto-close and auto-rename HTML/JSX tags
        autotag = { enable = true },
        -- Incremental selection
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "<C-space>",
            node_incremental = "<C-space>",
            scope_incremental = false,
            node_decremental = "<bs>",
          },
        },
        -- Textobjects
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = { query = "@function.outer", desc = "Around function" },
              ["if"] = { query = "@function.inner", desc = "Inside function" },
              ["ac"] = { query = "@class.outer", desc = "Around class" },
              ["ic"] = { query = "@class.inner", desc = "Inside class" },
              ["aa"] = { query = "@parameter.outer", desc = "Around argument" },
              ["ia"] = { query = "@parameter.inner", desc = "Inside argument" },
              ["ai"] = { query = "@conditional.outer", desc = "Around conditional" },
              ["ii"] = { query = "@conditional.inner", desc = "Inside conditional" },
              ["al"] = { query = "@loop.outer", desc = "Around loop" },
              ["il"] = { query = "@loop.inner", desc = "Inside loop" },
            },
          },
          move = {
            enable = true,
            goto_next_start = {
              ["]f"] = "@function.outer",
              ["]c"] = "@class.outer",
              ["]a"] = "@parameter.inner",
            },
            goto_next_end = {
              ["]F"] = "@function.outer",
              ["]C"] = "@class.outer",
            },
            goto_previous_start = {
              ["[f"] = "@function.outer",
              ["[c"] = "@class.outer",
              ["[a"] = "@parameter.inner",
            },
            goto_previous_end = {
              ["[F"] = "@function.outer",
              ["[C"] = "@class.outer",
            },
          },
          swap = {
            enable = true,
            swap_next = { ["<leader>sa"] = "@parameter.inner" },
            swap_previous = { ["<leader>sA"] = "@parameter.inner" },
          },
        },
      })
      end
      -- Run immediately; if module not found (load order), defer and retry
      if not pcall(setup) then
        vim.defer_fn(setup, 50)
      end
    end,
  },

  -- Show current context (sticky function/class header)
  {
    "nvim-treesitter/nvim-treesitter-context",
    lazy = false,
    event = "BufReadPost",
    opts = {
      enable = true,
      max_lines = 3,
      trim_scope = "outer",
    },
    keys = {
      { "<leader>uc", "<cmd>TSContextToggle<cr>", desc = "Toggle treesitter context" },
    },
  },
}
