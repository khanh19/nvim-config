return {
  {
    "akinsho/toggleterm.nvim",
    lazy = false,
    version = "*",
    keys = {
      { "<C-\\>", desc = "Toggle terminal" },
      { "<leader>Tf", desc = "Float terminal" },
      { "<leader>Th", desc = "Horizontal terminal" },
      { "<leader>Tv", desc = "Vertical terminal" },
      { "<leader>Tg", desc = "LazyGit" },
    },
    config = function()
      require("toggleterm").setup({
        size = function(term)
          if term.direction == "horizontal" then
            return 15
          elseif term.direction == "vertical" then
            return vim.o.columns * 0.4
          end
        end,
        open_mapping = [[<C-\>]],
        hide_numbers = true,
        shade_terminals = true,
        shading_factor = 2,
        start_in_insert = true,
        insert_mappings = true,
        terminal_mappings = true,
        persist_size = true,
        direction = "float",
        close_on_exit = true,
        shell = vim.o.shell,
        float_opts = {
          border = "curved",
          winblend = 0,
          highlights = {
            border = "Normal",
            background = "Normal",
          },
        },
      })

      -- Terminal keymaps (inside terminal)
      function _G.set_terminal_keymaps()
        local topts = { buffer = 0 }
        vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], topts)
        vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], topts)
        vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], topts)
        vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], topts)
        vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], topts)
      end
      vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

      -- Custom terminals
      local Terminal = require("toggleterm.terminal").Terminal

      -- Floating terminal
      local float_term = Terminal:new({ direction = "float" })
      vim.keymap.set("n", "<leader>Tf", function() float_term:toggle() end, { desc = "Float terminal" })

      -- Horizontal terminal
      local horizontal_term = Terminal:new({ direction = "horizontal" })
      vim.keymap.set("n", "<leader>Th", function() horizontal_term:toggle() end, { desc = "Horizontal terminal" })

      -- Vertical terminal
      local vertical_term = Terminal:new({ direction = "vertical" })
      vim.keymap.set("n", "<leader>Tv", function() vertical_term:toggle() end, { desc = "Vertical terminal" })

      -- LazyGit terminal
      local lazygit = Terminal:new({
        cmd = "lazygit",
        dir = "git_dir",
        direction = "float",
        float_opts = {
          border = "double",
        },
        on_open = function(term)
          vim.cmd("startinsert!")
          vim.api.nvim_buf_set_keymap(term.bufnr, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
        end,
      })
      vim.keymap.set("n", "<leader>Tg", function() lazygit:toggle() end, { desc = "LazyGit" })
    end,
  },
}
