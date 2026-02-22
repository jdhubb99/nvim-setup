# Neovim Configuration

A custom Neovim configuration built on Lua with LSP support, autocompletion, fuzzy finding, and more. Uses [packer.nvim](https://github.com/wbthomason/packer.nvim) for plugin management.

## Prerequisites

- [Neovim](https://neovim.io/) >= 0.11
- [Git](https://git-scm.com/)
- A [Nerd Font](https://www.nerdfonts.com/) installed and configured in your terminal (for icons)
- [Node.js](https://nodejs.org/) (for LSP servers and Copilot)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (for Telescope live grep)
- [tmux](https://github.com/tmux/tmux) (optional, for tmux-navigator integration)

### macOS (Homebrew)

```bash
brew install neovim node ripgrep
```

## Installation

1. **Back up any existing config:**

   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   ```

2. **Clone this repository:**

   ```bash
   git clone https://github.com/jdhubb99/nvim-setup.git ~/.config/nvim
   ```

3. **Launch Neovim:**

   ```bash
   nvim
   ```

   On first launch, packer.nvim will be automatically installed and will begin downloading all plugins. You may see errors until the initial sync completes.

4. **Restart Neovim** after the sync finishes to load everything cleanly.

5. **Install LSP servers:**

   Open Neovim and run `:Mason` to verify that LSP servers are being installed. The following are configured to auto-install:

   - `html`, `ts_ls`, `cssls`, `tailwindcss`, `lua_ls`, `astro`, `graphql`, `jdtls` (Java), `pyright` (Python)

6. **Install formatters/linters:**

   These are also auto-installed via Mason:

   - `prettier` (JS/TS/CSS/HTML formatting)
   - `stylua` (Lua formatting)
   - `eslint_d` (JS/TS linting)

## Project Structure

```
~/.config/nvim/
├── init.lua                          # Entry point, loads all modules
├── lua/jake/
│   ├── core/
│   │   ├── colorscheme.lua           # Nightfly color scheme
│   │   ├── keymaps.lua               # General and plugin keymaps
│   │   └── options.lua               # Neovim options (tabs, search, etc.)
│   ├── plugins-setup.lua             # Packer plugin definitions
│   └── plugins/
│       ├── autopairs.lua             # Auto-close brackets/quotes
│       ├── bufferline.lua            # Buffer tabs
│       ├── comment.lua               # Toggle comments
│       ├── gitsigns.lua              # Git change indicators
│       ├── harpoon.lua               # Quick file navigation
│       ├── lualine.lua               # Status line
│       ├── nvim-cmp.lua              # Autocompletion
│       ├── nvim-tree.lua             # File explorer
│       ├── telescope.lua             # Fuzzy finder
│       ├── treesitter.lua            # Syntax highlighting
│       ├── undotree.lua              # Undo history
│       └── lsp/
│           ├── lspconfig.lua         # LSP server configuration
│           ├── lspsaga.lua           # Enhanced LSP UI
│           ├── mason.lua             # LSP/formatter/linter installer
│           └── null-ls.lua           # Formatting and linting
└── CHEATSHEET.md                     # Full keybinding reference
```

## Keybindings

The leader key is **Space**. See [CHEATSHEET.md](CHEATSHEET.md) for a complete list of all keybindings organized by plugin.

Here are some of the most commonly used bindings to get started:

| Shortcut | Action |
|----------|--------|
| `Space e` | Toggle file explorer |
| `Space ff` | Find files |
| `Space fs` | Search text across files |
| `Space w` | Save file |
| `Space q` | Quit |
| `gd` | Peek definition |
| `K` | Hover documentation |
| `Space ca` | Code actions |
| `Space ha` | Add file to harpoon |
| `Space ht` | Open harpoon menu |
| `Space u` | Toggle undo tree |
| `gcc` | Toggle line comment |

## Updating Plugins

Open Neovim and run:

```
:PackerSync
```

This will update all plugins and regenerate the compiled loader.

## Troubleshooting

- **Icons not rendering:** Make sure you have a [Nerd Font](https://www.nerdfonts.com/) installed and set as your terminal font.
- **Telescope grep not working:** Install `ripgrep` (`brew install ripgrep` on macOS).
- **LSP server not starting:** Run `:Mason` and verify the server is installed. Check `:LspInfo` for status.
- **Formatter not running on save:** Run `:Mason` and ensure `prettier`/`stylua` are installed. Check `:NullLsInfo` for active sources.
