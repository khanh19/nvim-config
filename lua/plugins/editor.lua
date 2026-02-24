return {
  -- ── Auto pairs ─────────────────────────────────────────────
  {
    "windwp/nvim-autopairs",
    lazy = false,
    event = "InsertEnter",
    opts = {
      check_ts = true,  -- use treesitter
      ts_config = {
        lua = { "string", "source" },
        javascript = { "string", "template_string" },
      },
    },
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
      -- Auto-insert `(` after selecting a function in cmp
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },

  -- ── Comment toggling ───────────────────────────────────────
  {
    "numToStr/Comment.nvim",
    lazy = false,
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
    config = function()
      require("Comment").setup({
        pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
      })
    end,
  },
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    lazy = false,
    opts = { enable_autocmd = false },
  },

  -- ── Surround (add/change/delete brackets, quotes, etc.) ───
  {
    "kylechui/nvim-surround",
    lazy = false,
    version = "*",
    event = "VeryLazy",
    opts = {},
  },

  -- ── Illuminate (highlight same words under cursor) ─────────
  {
    "RRethy/vim-illuminate",
    lazy = false,
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("illuminate").configure({
        delay = 200,
        large_file_cutoff = 2000,
        large_file_overrides = { providers = { "lsp" } },
        filetypes_denylist = {
          "NvimTree", "Trouble", "alpha", "toggleterm",
          "lazy", "mason", "notify",
        },
      })
    end,
  },

  -- ── Leap (fast motion) ─────────────────────────────────────
  {
    url = "https://codeberg.org/andyg/leap.nvim",
    lazy = false,
    event = "VeryLazy",
    dependencies = { "tpope/vim-repeat" },
    config = function()
      require("leap").add_default_mappings(true)
    end,
  },

  -- ── Search and replace ─────────────────────────────────────
  {
    "nvim-pack/nvim-spectre",
    lazy = false,
    cmd = "Spectre",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>sr", function() require("spectre").open() end, desc = "Search & Replace (Spectre)" },
      { "<leader>sw", function() require("spectre").open_visual({ select_word = true }) end, desc = "Replace word" },
    },
    opts = {},
  },

  -- ── Better word motions ────────────────────────────────────
  { "chaoren/vim-wordmotion", lazy = false, event = "VeryLazy" },

  -- ── Undo tree visualization ────────────────────────────────
  {
    "mbbill/undotree",
    lazy = false,
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>uu", "<cmd>UndotreeToggle<cr>", desc = "Toggle undo tree" },
    },
  },

  -- ── Markdown preview ───────────────────────────────────────
  {
    "iamcco/markdown-preview.nvim",
    lazy = false,
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = "cd app && npx --yes yarn install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown preview" },
    },
  },
}
