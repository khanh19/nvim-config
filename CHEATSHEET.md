# Neovim IDE Cheatsheet

> **Leader key** = `Space`
> Press `Space` and wait to see all available keybindings via **which-key**.

---

## Prerequisites

Install these before first launch:

```bash
# Neovim 0.10+ required
brew install neovim

# Required dependencies
brew install ripgrep fd node npm

# Optional but recommended
brew install lazygit

# For a Nerd Font (icons), install one from https://www.nerdfonts.com/
# Example:
brew install --cask font-jetbrains-mono-nerd-font
```

## First Launch

```bash
nvim
```

On first launch, **lazy.nvim** will automatically:
1. Clone and install all plugins
2. **Mason** will auto-install LSP servers, formatters, and linters
3. **Treesitter** will auto-install language parsers

Wait for everything to finish, then restart Neovim.

---

## File Structure

```
~/.config/nvim/
├── init.lua                  # Entry point (bootstraps lazy.nvim)
├── lua/
│   ├── config/
│   │   ├── options.lua       # Editor settings
│   │   ├── keymaps.lua       # General keybindings
│   │   └── autocmds.lua      # Autocommands
│   └── plugins/
│       ├── colorscheme.lua   # Catppuccin theme
│       ├── nvim-tree.lua     # File explorer
│       ├── lsp.lua           # LSP + Mason
│       ├── cmp.lua           # Autocompletion
│       ├── treesitter.lua    # Syntax highlighting
│       ├── telescope.lua     # Fuzzy finder
│       ├── toggleterm.lua    # Terminal
│       ├── ui.lua            # Statusline, tabs, dashboard, etc.
│       ├── git.lua           # Git integration
│       ├── editor.lua        # Autopairs, comments, surround, etc.
│       ├── formatting.lua    # Formatters + linters
│       └── dap.lua           # Debugging
```

---

## Navigation

### Window / Split Management

| Key | Action |
|-----|--------|
| `Ctrl+h/j/k/l` | Move between windows |
| `Space sv` | Split vertically |
| `Space sh` | Split horizontally |
| `Space se` | Equalize split sizes |
| `Space sx` | Close current split |
| `Ctrl+Up/Down` | Resize height |
| `Ctrl+Left/Right` | Resize width |

### Buffer Navigation

| Key | Action |
|-----|--------|
| `Shift+L` | Next buffer |
| `Shift+H` | Previous buffer |
| `Space bd` | Close buffer |
| `Space bD` | Close all buffers |
| `Space bo` | Close other buffers |
| `Alt+1..5` | Jump to buffer 1-5 |
| `Space bp` | Pin buffer |
| `Space <Space>` | Buffer switcher (Telescope) |

### Tab Navigation

| Key | Action |
|-----|--------|
| `Space to` | New tab |
| `Space tx` | Close tab |
| `Space tn` | Next tab |
| `Space tp` | Previous tab |

---

## File Explorer (NvimTree)

| Key | Action |
|-----|--------|
| `Space n` | Toggle file explorer |
| `Space nf` | Find current file in tree |
| `Space nr` | Refresh tree |

**Inside NvimTree:**
- `a` — Create file/directory (end name with `/` for directory)
- `d` — Delete
- `r` — Rename
- `x` — Cut
- `c` — Copy
- `p` — Paste
- `Enter` — Open file
- `v` — Open in vertical split
- `s` — Open in horizontal split
- `H` — Toggle hidden files
- `R` — Refresh

---

## Fuzzy Finder (Telescope)

| Key | Action |
|-----|--------|
| `Space ff` | Find files |
| `Space fg` | Live grep (search in files) |
| `Space fw` | Grep word under cursor |
| `Space fr` | Recent files |
| `Space fb` | Find buffers |
| `Space fh` | Help tags |
| `Space fk` | Keymaps |
| `Space fc` | Commands |
| `Space fd` | Diagnostics |
| `Space fm` | Marks |
| `Space fR` | Registers |
| `Space ft` | Colorschemes |
| `Space fs` | Document symbols |
| `Space fS` | Workspace symbols |
| `Space /` | Fuzzy find in current buffer |

**Inside Telescope:**
- `Ctrl+j/k` — Navigate items
- `Ctrl+n/p` — Cycle history
- `Ctrl+q` — Send to quickfix
- `Esc` — Close

---

## LSP (Language Server)

### Code Navigation

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | Find all references |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `K` | Hover documentation |
| `Ctrl+k` (insert) | Signature help |

### Code Actions

| Key | Action |
|-----|--------|
| `Space la` | Code actions (quick fixes) |
| `Space lr` | Rename symbol |
| `Space lf` | Format buffer |
| `Space lh` | Toggle inlay hints |
| `Space lm` | Open Mason installer |
| `Space ll` | Trigger linting |

### Diagnostics

| Key | Action |
|-----|--------|
| `]d` | Next diagnostic |
| `[d` | Previous diagnostic |
| `Space e` | Show diagnostic float |
| `Space ld` | Buffer diagnostics (Telescope) |
| `Space lD` | Workspace diagnostics (Telescope) |
| `Space xx` | Diagnostics panel (Trouble) |
| `Space xX` | Buffer diagnostics (Trouble) |
| `Space xs` | Symbols outline (Trouble) |
| `Space xl` | Diagnostics to location list |

---

## Autocompletion

| Key | Action |
|-----|--------|
| `Ctrl+Space` | Trigger completion |
| `Tab` / `Ctrl+j` | Next item |
| `Shift+Tab` / `Ctrl+k` | Previous item |
| `Enter` | Confirm selection |
| `Ctrl+e` | Cancel |
| `Ctrl+b/f` | Scroll docs |

Completion works in:
- **Insert mode** — LSP, snippets, buffer, paths
- **Command line (`:`)** — Commands and paths
- **Search (`/`)** — Buffer words

---

## Terminal

| Key | Action |
|-----|--------|
| `Ctrl+\` | Toggle floating terminal |
| `Space Tf` | Floating terminal |
| `Space Th` | Horizontal terminal |
| `Space Tv` | Vertical terminal |
| `Space Tg` | LazyGit (requires `lazygit`) |

**Inside terminal:**
- `Esc` — Enter normal mode
- `Ctrl+h/j/k/l` — Navigate to other windows

---

## Git Integration

### Telescope Git

| Key | Action |
|-----|--------|
| `Space gc` | Git commits |
| `Space gs` | Git status |
| `Space gb` | Git branches |

### Gitsigns (Hunk Actions)

| Key | Action |
|-----|--------|
| `]h` | Next hunk |
| `[h` | Previous hunk |
| `Space ghs` | Stage hunk |
| `Space ghr` | Reset hunk |
| `Space ghS` | Stage entire buffer |
| `Space ghu` | Undo stage hunk |
| `Space ghR` | Reset entire buffer |
| `Space ghp` | Preview hunk |
| `Space ghb` | Blame line (full) |
| `Space ghd` | Diff this file |
| `Space gtb` | Toggle line blame |
| `Space gtd` | Toggle deleted lines |

---

## Editing

### General

| Key | Action |
|-----|--------|
| `jk` or `jj` | Exit insert mode |
| `Ctrl+s` | Save file (normal & insert) |
| `Space w` | Save file |
| `Space q` | Quit |
| `Space Q` | Force quit all |
| `Space d` | Duplicate line |
| `Ctrl+a` | Select all |
| `Esc` | Clear search highlight |

### Line Movement

| Key | Action |
|-----|--------|
| `Alt+j` | Move line/selection down |
| `Alt+k` | Move line/selection up |
| `<` (visual) | Indent left (stay in visual) |
| `>` (visual) | Indent right (stay in visual) |

### Comments (gcc / gc)

| Key | Action |
|-----|--------|
| `gcc` | Toggle comment (line) |
| `gc` (visual) | Toggle comment (selection) |
| `gbc` | Toggle block comment |

### Surround

| Key | Action |
|-----|--------|
| `ys{motion}{char}` | Add surround (e.g., `ysiw"` wraps word in `"`) |
| `ds{char}` | Delete surround (e.g., `ds"` removes `"`) |
| `cs{old}{new}` | Change surround (e.g., `cs"'` changes `"` to `'`) |

### Treesitter Text Objects

| Key | Action |
|-----|--------|
| `af` / `if` | Around / inside function |
| `ac` / `ic` | Around / inside class |
| `aa` / `ia` | Around / inside argument |
| `ai` / `ii` | Around / inside conditional |
| `al` / `il` | Around / inside loop |

### Treesitter Navigation

| Key | Action |
|-----|--------|
| `]f` / `[f` | Next / prev function |
| `]c` / `[c` | Next / prev class |
| `]a` / `[a` | Next / prev argument |
| `Ctrl+Space` | Start / expand selection |
| `Backspace` | Shrink selection |

### Search & Replace

| Key | Action |
|-----|--------|
| `Space sr` | Open Spectre (search & replace) |
| `Space sw` | Replace word under cursor |

### Motion (Leap)

| Key | Action |
|-----|--------|
| `s{char}{char}` | Leap forward to match |
| `S{char}{char}` | Leap backward to match |

---

## Debugging (DAP)

| Key | Action |
|-----|--------|
| `F5` / `Space Dc` | Continue / Start debugging |
| `F10` / `Space Do` | Step over |
| `F11` / `Space Di` | Step into |
| `F12` / `Space DO` | Step out |
| `Space Db` | Toggle breakpoint |
| `Space DB` | Conditional breakpoint |
| `Space Du` | Toggle DAP UI |
| `Space De` | Evaluate expression |
| `Space Dr` | Toggle REPL |
| `Space Dl` | Run last debug session |
| `Space Dt` | Terminate |

### Language-specific Debug

| Key | Action |
|-----|--------|
| `Space Dpt` | Debug Python test method |
| `Space Dpc` | Debug Python test class |
| `Space Dgt` | Debug Go test |
| `Space Dgl` | Debug Go last test |

---

## UI Features

| Key | Action |
|-----|--------|
| `Space uc` | Toggle treesitter context |
| `Space uu` | Toggle undo tree |
| `Space mp` | Markdown preview |
| `]t` / `[t` | Next / prev TODO comment |
| `Space xt` | TODO list (Telescope) |

---

## Useful Commands

```vim
:Lazy                " Plugin manager UI
:Mason               " LSP/formatter/linter installer
:LspInfo             " Show active LSP servers
:ConformInfo         " Show active formatters
:TSUpdate            " Update Treesitter parsers
:checkhealth         " Diagnose issues
:Telescope keymaps   " Search all keybindings
```

---

## Scrolling & Centering

| Key | Action |
|-----|--------|
| `Ctrl+d` | Half page down (centered) |
| `Ctrl+u` | Half page up (centered) |
| `n` / `N` | Next/prev search (centered) |

---

## Quickfix

| Key | Action |
|-----|--------|
| `Space co` | Open quickfix |
| `Space cc` | Close quickfix |
| `Space cn` | Next quickfix item |
| `Space cp` | Previous quickfix item |

---

## Tips

1. **Press `Space` and wait** — which-key will show all available keybindings
2. **`:Telescope keymaps`** — searchable list of every keybinding
3. **Format on save** is enabled by default (disable in `plugins/formatting.lua`)
4. **LSP auto-installs** — just open a file and Mason will install the server
5. **Colorscheme** — change `flavour` in `plugins/colorscheme.lua` (latte/frappe/macchiato/mocha)
6. **Nerd Font required** — icons need a patched font in your terminal
