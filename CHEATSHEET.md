# Neovim Plugin Cheat Sheet

**Leader key: `Space`**

## General Keymaps

| Shortcut | Mode | Action |
|----------|------|--------|
| `jk` | Insert | Exit insert mode |
| `Space w` | Normal | Save file |
| `Space q` | Normal | Quit |
| `Space nh` | Normal | Clear search highlights |
| `x` | Normal | Delete character (without yanking) |
| `Space +` | Normal | Increment number |
| `Space -` | Normal | Decrement number |
| `Ctrl-d` | Normal | Half page down (cursor centered) |
| `Ctrl-u` | Normal | Half page up (cursor centered) |
| `Alt-j` / `Alt-k` | Normal | Move current line down/up |
| `J` / `K` | Visual | Move selected lines down/up |

## Window & Tab Management

| Shortcut | Action |
|----------|--------|
| `Space sv` | Split window vertically |
| `Space sh` | Split window horizontally |
| `Space se` | Equalize split sizes |
| `Space sx` | Close current split |
| `Space to` | New tab |
| `Space tx` | Close tab |
| `Space tn` | Next tab |
| `Space tb` | Previous tab |

## vim-tmux-navigator

Navigate seamlessly between Neovim splits and tmux panes:

| Shortcut | Action |
|----------|--------|
| `Ctrl-h` | Move to left split/pane |
| `Ctrl-j` | Move to bottom split/pane |
| `Ctrl-k` | Move to top split/pane |
| `Ctrl-l` | Move to right split/pane |

## vim-maximizer

| Shortcut | Action |
|----------|--------|
| `Space sm` | Toggle maximize/restore current split |

## NvimTree (File Explorer)

| Shortcut | Action |
|----------|--------|
| `Space e` | Toggle file explorer |

Inside the tree: `a` = create file, `d` = delete, `r` = rename, `Enter` = open, `c` = copy, `p` = paste, `x` = cut

## Telescope (Fuzzy Finder)

| Shortcut | Action |
|----------|--------|
| `Space ff` | Find files |
| `Space fs` | Live grep (search text in files) |
| `Space fc` | Grep string under cursor |
| `Space fb` | List open buffers |
| `Space fh` | Search help tags |

Inside Telescope: `Ctrl-j`/`Ctrl-k` = navigate results, `Ctrl-q` = send to quickfix list, `Enter` = open, `Esc` = close

## Bufferline (Buffer Tabs)

| Shortcut | Action |
|----------|--------|
| `Space bn` | Next buffer |
| `Space bb` | Previous buffer |
| `Space bf` | Pick a buffer by letter |
| `Space bx` | Pick a buffer to close |
| `Space bxr` | Close all buffers to the right |
| `Space bxl` | Close all buffers to the left |

## Harpoon (Quick File Navigation)

| Shortcut | Action |
|----------|--------|
| `Space ha` | Add current file to harpoon |
| `Space ht` | Toggle harpoon quick menu |
| `Space h1` - `Space h9` | Jump to harpoon file 1-9 |

## Undotree (Undo History)

| Shortcut | Action |
|----------|--------|
| `Space u` | Toggle undo tree panel |

## LSP (Language Server)

| Shortcut | Action |
|----------|--------|
| `gd` | Peek definition (Lspsaga) |
| `gD` | Go to declaration |
| `gf` | Find references/definition (Lspsaga) |
| `gi` | Go to implementation |
| `K` | Hover documentation |
| `Space ca` | Code actions |
| `Space rn` | Smart rename |
| `Space D` | Show line diagnostics |
| `Space d` | Show cursor diagnostics |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `Space o` | Toggle outline |
| `Space oi` | Organize imports (TypeScript only) |

## Autocompletion (nvim-cmp)

| Shortcut | Action |
|----------|--------|
| `Ctrl-k` | Previous suggestion |
| `Ctrl-j` | Next suggestion |
| `Ctrl-b` | Scroll docs up |
| `Ctrl-f` | Scroll docs down |
| `Ctrl-Space` | Show completions |
| `Enter` | Confirm selection |
| `Ctrl-e` | Close completion menu |

## vim-surround

| Command | Action |
|---------|--------|
| `ys<motion><char>` | Add surround (e.g. `ysiw"` = surround word with `"`) |
| `ds<char>` | Delete surround (e.g. `ds"` = remove surrounding `"`) |
| `cs<old><new>` | Change surround (e.g. `cs"'` = change `"` to `'`) |
| `S<char>` | Surround selection (visual mode) |

## Comment.nvim

| Command | Action |
|---------|--------|
| `gcc` | Toggle comment on current line |
| `gc<motion>` | Toggle comment on motion (e.g. `gc5j` = comment 5 lines down) |
| `gc` | Toggle comment on selection (visual mode) |

## ReplaceWithRegister

| Command | Action |
|---------|--------|
| `gr<motion>` | Replace motion with register contents (e.g. `griw` = replace word) |
| `grr` | Replace entire line with register |

## Gitsigns (Git Integration)

Shows added/modified/deleted line indicators in the sign column (left gutter). Use `:Gitsigns` commands for staging hunks, blame, etc.

## Copilot

GitHub Copilot provides inline AI suggestions as you type. `Tab` to accept, `Ctrl-]` to dismiss.

## Formatting (none-ls / null-ls)

Auto-formats on save using:
- **prettier** for JS/TS/CSS/HTML
- **stylua** for Lua
- **eslint_d** for JS/TS linting (when `.eslintrc.js` exists)

## Installed LSP Servers (via Mason)

`html`, `ts_ls`, `cssls`, `tailwindcss`, `lua_ls`, `astro`, `graphql`, `jdtls` (Java), `pyright` (Python)

Run `:Mason` to manage LSP servers, formatters, and linters.
