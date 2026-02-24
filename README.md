# Neovim IDE Configuration

Full-featured Neovim IDE with LSP, completion, debugging, fuzzy finding, and Git integration.

## Prerequisites

Install these before launching Neovim:

```bash
# Required
brew install neovim         # Neovim 0.10+
brew install ripgrep         # Telescope live grep
brew install node            # LSP servers, formatters (npm)
xcode-select --install       # C compiler for treesitter parsers

# Optional (for language-specific tools)
brew install go              # Go LSP/tools
brew install rust-analyzer   # Rust LSP
brew install python3         # Python LSP/debugger
brew install lazygit         # Git TUI (used by <leader>Tg)
```

After first launch, run `:Mason` to verify LSP servers installed correctly.

## Directory Structure

```
~/.config/nvim/
  init.lua                    -- Entry point: leader key, lazy.nvim bootstrap
  lua/
    config/
      options.lua             -- Editor settings (tabs, search, appearance)
      keymaps.lua             -- Global keybindings
      autocmds.lua            -- Auto-commands (yank highlight, trim whitespace)
    plugins/
      cmp.lua                 -- Autocompletion (nvim-cmp + sources)
      colorscheme.lua         -- Catppuccin theme
      dap.lua                 -- Debugger (DAP)
      editor.lua              -- Editing tools (comments, surround, pairs, leap)
      formatting.lua          -- Formatters (conform) + linters (nvim-lint)
      git.lua                 -- Git signs + blame
      lsp.lua                 -- LSP servers (Mason + lspconfig)
      nvim-tree.lua           -- File explorer
      telescope.lua           -- Fuzzy finder
      toggleterm.lua          -- Terminal
      treesitter.lua          -- Syntax highlighting + textobjects
      ui.lua                  -- Statusline, bufferline, dashboard, notifications
```

## Leader Key

The leader key is **Space**. All `<leader>` mappings below mean pressing Space first.

Press Space and wait to see the which-key popup showing all available groups.

## Keybinding Reference

### General

| Key | Action |
|-----|--------|
| `jk` or `jj` | Exit insert mode |
| `<Esc>` | Clear search highlight |
| `<C-s>` | Save file (normal + insert) |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>Q` | Force quit all |
| `<C-a>` | Select all |
| `<leader>d` | Duplicate line |
| `<A-j>` / `<A-k>` | Move line(s) down/up |
| `<` / `>` (visual) | Indent and stay in visual mode |

### Windows

| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Navigate between windows |
| `<leader>sv` | Split vertically |
| `<leader>sh` | Split horizontally |
| `<leader>se` | Equalize split sizes |
| `<leader>sx` | Close current split |
| `<C-Up/Down/Left/Right>` | Resize window |

### Buffers

| Key | Action |
|-----|--------|
| `Shift-L` | Next buffer |
| `Shift-H` | Previous buffer |
| `<leader>bd` | Close buffer |
| `<leader>bD` | Close all buffers |
| `<leader>bp` | Pin buffer |
| `<leader>bo` | Close other buffers |
| `<leader>bl` / `<leader>bh` | Close buffers right/left |
| `<A-1>` to `<A-5>` | Jump to buffer 1-5 |
| `<leader><leader>` | Switch buffer (Telescope) |

### Tabs

| Key | Action |
|-----|--------|
| `<leader>to` | New tab |
| `<leader>tx` | Close tab |
| `<leader>tn` / `<leader>tp` | Next/previous tab |

### File Explorer (NvimTree)

| Key | Action |
|-----|--------|
| `<leader>n` | Toggle file explorer |
| `<leader>nf` | Find current file in explorer |
| `<leader>nr` | Refresh explorer |

### Fuzzy Finder (Telescope)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search text in all files) |
| `<leader>fw` | Grep word under cursor |
| `<leader>fr` | Recent files |
| `<leader>fb` | Find buffers |
| `<leader>/` | Fuzzy find in current buffer |
| `<leader>fh` | Help tags |
| `<leader>fk` | Keymaps |
| `<leader>fc` | Commands |
| `<leader>fd` | Diagnostics |
| `<leader>fm` | Marks |
| `<leader>fR` | Registers |
| `<leader>ft` | Colorschemes |
| `<leader>fs` | Document symbols (LSP) |
| `<leader>fS` | Workspace symbols (LSP) |

**Inside Telescope:**

| Key | Action |
|-----|--------|
| `<C-j>` / `<C-k>` | Move selection down/up |
| `<C-q>` | Send selected to quickfix |
| `<Esc>` or `q` | Close |

### LSP (active when a language server attaches)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | Find references |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `K` | Hover documentation |
| `<C-k>` (insert) | Signature help |
| `<leader>la` | Code action |
| `<leader>lr` | Rename symbol |
| `<leader>lf` | Format buffer |
| `<leader>ls` | Signature help |
| `<leader>ld` | Buffer diagnostics |
| `<leader>lD` | Workspace diagnostics |
| `<leader>lh` | Toggle inlay hints |
| `<leader>lm` | Open Mason installer |
| `]d` / `[d` | Next/previous diagnostic |
| `<leader>e` | Show diagnostic float |

### Git

| Key | Action |
|-----|--------|
| `]h` / `[h` | Next/previous hunk |
| `<leader>ghs` | Stage hunk |
| `<leader>ghr` | Reset hunk |
| `<leader>ghS` | Stage entire buffer |
| `<leader>ghu` | Undo stage hunk |
| `<leader>ghR` | Reset entire buffer |
| `<leader>ghp` | Preview hunk |
| `<leader>ghb` | Blame line (full) |
| `<leader>ghd` | Diff this |
| `<leader>ghD` | Diff this (~) |
| `<leader>gtb` | Toggle line blame |
| `<leader>gtd` | Toggle deleted |
| `<leader>gc` | Git commits (Telescope) |
| `<leader>gs` | Git status (Telescope) |
| `<leader>gb` | Git branches (Telescope) |

### Diagnostics / Trouble

| Key | Action |
|-----|--------|
| `<leader>xx` | Toggle diagnostics (Trouble) |
| `<leader>xX` | Buffer diagnostics (Trouble) |
| `<leader>xs` | Symbols (Trouble) |
| `<leader>xt` | Todo list (Telescope) |
| `<leader>xl` | Diagnostics to loclist |
| `]t` / `[t` | Next/previous todo comment |

### Incremental Selection (Treesitter)

| Key | Action |
|-----|--------|
| `<C-Space>` | Start/expand selection (node) |
| `<BS>` | Shrink selection (node) |

### Search & Replace (Spectre)

| Key | Action |
|-----|--------|
| `<leader>sr` | Open search & replace |
| `<leader>sw` | Replace word under cursor |

### Editing Tools

| Key | Action |
|-----|--------|
| `gcc` | Toggle comment (line) |
| `gc` (visual) | Toggle comment (selection) |
| `s{char}{char}` | Leap to a location |
| `ys{motion}{char}` | Add surround (e.g. `ysiw"` wraps word in quotes) |
| `ds{char}` | Delete surround (e.g. `ds"` removes quotes) |
| `cs{old}{new}` | Change surround (e.g. `cs"'` changes `"` to `'`) |
| `<leader>uu` | Toggle undo tree |

### Completion (nvim-cmp)

| Key | Action |
|-----|--------|
| `<C-Space>` | Trigger completion |
| `<C-j>` / `<C-k>` | Navigate items |
| `<C-n>` / `<C-p>` | Navigate items (alternative) |
| `<Tab>` / `<S-Tab>` | Navigate items or jump in snippet |
| `<CR>` | Confirm selection (must select first) |
| `<C-e>` | Abort completion |
| `<C-b>` / `<C-f>` | Scroll docs |

Completion also works in `:` command line and `/` search, with path and command sources.

### Terminal (ToggleTerm)

| Key | Action |
|-----|--------|
| `` <C-\> `` | Toggle floating terminal |
| `<leader>Tf` | Float terminal |
| `<leader>Th` | Horizontal terminal |
| `<leader>Tv` | Vertical terminal |
| `<leader>Tg` | LazyGit |
| `<Esc>` (in terminal) | Exit terminal mode |

### Debugging (DAP)

| Key | Action |
|-----|--------|
| `<leader>Db` | Toggle breakpoint |
| `<leader>DB` | Conditional breakpoint |
| `<leader>Dc` or `<F5>` | Continue / Start |
| `<leader>Di` or `<F11>` | Step into |
| `<leader>Do` or `<F10>` | Step over |
| `<leader>DO` or `<F12>` | Step out |
| `<leader>Dr` | Toggle REPL |
| `<leader>Dl` | Run last |
| `<leader>Dt` | Terminate |
| `<leader>Du` | Toggle DAP UI |
| `<leader>De` | Eval expression |
| `<leader>Dpt` | Debug Python test method |
| `<leader>Dpc` | Debug Python test class |
| `<leader>Dgt` | Debug Go test |
| `<leader>Dgl` | Debug Go last test |

### Textobjects (Treesitter)

Use with operators like `d`, `y`, `c`, `v`:

| Key | Selects |
|-----|---------|
| `af` / `if` | Around/inside function |
| `ac` / `ic` | Around/inside class |
| `aa` / `ia` | Around/inside argument |
| `ai` / `ii` | Around/inside conditional |
| `al` / `il` | Around/inside loop |
| `ih` | Git hunk (visual/operator) |

**Motions:**

| Key | Action |
|-----|--------|
| `]f` / `[f` | Next/previous function start |
| `]c` / `[c` | Next/previous class start |
| `]a` / `[a` | Next/previous argument |
| `]F` / `[F` | Next/previous function end |
| `]C` / `[C` | Next/previous class end |

**Swap:**

| Key | Action |
|-----|--------|
| `<leader>sa` | Swap argument with next |
| `<leader>sA` | Swap argument with previous |

### Quickfix

| Key | Action |
|-----|--------|
| `<leader>cn` | Next quickfix item |
| `<leader>cp` | Previous quickfix item |
| `<leader>co` | Open quickfix list |
| `<leader>cc` | Close quickfix list |

### Formatting & Linting

| Key | Action |
|-----|--------|
| `<leader>lf` | Format buffer (conform) |
| `<leader>ll` | Trigger linting manually |

### UI Toggles

| Key | Action |
|-----|--------|
| `<leader>uc` | Toggle treesitter context (sticky header) |

### Dashboard & Misc

| Key | Action |
|-----|--------|
| `<leader>;` | Open dashboard |
| `<leader>mp` | Markdown preview in browser |
| `<C-d>` / `<C-u>` | Half page down/up (centered) |
| `n` / `N` | Next/prev search result (centered) |

## Commands

| Command | Action |
|---------|--------|
| `:Lazy` | Plugin manager (install, update, sync) |
| `:Mason` | LSP/tool installer |
| `:Alpha` | Dashboard |
| `:Telescope` | Fuzzy finder |
| `:Trouble` | Diagnostics panel |
| `:Spectre` | Search and replace |
| `:ConformInfo` | Show active formatters |
| `:TSUpdate` | Update treesitter parsers |
| `:MarkdownPreview` | Preview markdown in browser |

## LSP Servers Installed via Mason

| Server | Language |
|--------|----------|
| `lua_ls` | Lua |
| `pyright` | Python |
| `ts_ls` | TypeScript/JavaScript |
| `gopls` | Go |
| `rust_analyzer` | Rust |
| `clangd` | C/C++ |
| `jdtls` | Java |
| `html` / `cssls` | HTML/CSS |
| `tailwindcss` | Tailwind CSS |
| `eslint` | JS/TS linting |
| `emmet_ls` | Emmet abbreviations |
| `jsonls` / `yamlls` / `taplo` | JSON/YAML/TOML |
| `dockerls` | Dockerfile |
| `bashls` | Bash |

## Formatters & Linters

**Formatters** (run on save via conform.nvim):

| Language | Formatter |
|----------|-----------|
| Lua | stylua |
| Python | isort, black |
| JS/TS/HTML/CSS/JSON/YAML/Markdown | prettier |
| Go | goimports, gofumpt |
| C/C++ | clang-format |
| Shell | shfmt |

**Linters** (run on save via nvim-lint):

| Language | Linter |
|----------|--------|
| JS/TS | eslint_d |
| Python | pylint |
| Shell | shellcheck |
| Go | golangci_lint |

## Editor Defaults

- **Tabs:** 4 spaces (2 spaces for Lua, JS, TS, JSON, YAML, HTML, CSS)
- **Line numbers:** Relative
- **Search:** Case-insensitive (smart-case when uppercase used)
- **Clipboard:** System clipboard (`unnamedplus`)
- **Mouse:** Enabled
- **Undo:** Persistent (survives restart)
- **Colorscheme:** Catppuccin (dark)
- **Folding:** Treesitter-based, all open by default

## Auto-behaviors

- Highlight text briefly on yank
- Trim trailing whitespace on save
- Restore cursor position when reopening files
- Auto-resize splits on terminal resize
- Close help/man/info windows with `q`
- Auto-create parent directories on save
- Format on save (conform.nvim)
- Auto-insert `(` after selecting a function completion
- Auto-close/rename HTML tags (nvim-ts-autotag)
