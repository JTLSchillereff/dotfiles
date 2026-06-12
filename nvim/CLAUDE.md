# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

Personal Neovim configuration based on [kickstart.nvim](https://github.com/nvim-kickstart/kickstart.nvim). All plugin management is handled by [lazy.nvim](https://github.com/folke/lazy.nvim).

## Lua formatting

Formatting is enforced by **stylua**. Config lives in `.stylua.toml`:
- Tabs (not spaces), indent width 1
- Column width 160
- Single quotes preferred
- No parentheses around function calls where optional

Run manually: `stylua lua/ init.lua`

Format-on-save is active for Lua via conform.nvim (calls stylua). C/C++ files are explicitly excluded from format-on-save.

## Architecture

```
init.lua                        # Main entry — options, keymaps, lazy.nvim bootstrap & all plugin specs
lua/
  kickstart/plugins/            # Optional kickstart plugins (opt-in via require in init.lua)
  custom/plugins/               # Personal plugin overrides and additions
    colorscheme.lua             # Multiple colorscheme definitions (rose-pine, gruvbox, kanagawa, tokyonight, solarized-osaka)
    42-header.lua               # 42 school header plugin (user: jleal)
    init.lua                    # Returns {} — add new custom plugins here or in separate files
  current-theme.lua             # Single line: sets the active colorscheme (currently rose-pine)
```

**Plugin loading pattern:** `init.lua` passes `{ import = 'custom/plugins' }` to lazy.nvim, so every file under `lua/custom/plugins/` that returns a plugin spec is automatically loaded.

## Active colorscheme

The active theme is set in `init.lua` inside the `sainnhe/everforest` plugin config block (`vim.cmd.colorscheme 'everforest'`). The `lua/current-theme.lua` file also exists but is currently commented out in `init.lua`. Multiple other colorschemes are defined in `lua/custom/plugins/colorscheme.lua` and can be activated by changing the `vim.cmd.colorscheme` call.

## Key plugin choices

| Plugin | Purpose |
|--------|---------|
| `blink.cmp` | Completion (replaces nvim-cmp) |
| `conform.nvim` | Formatting (format-on-save + `<leader>f`) |
| `nvim-lspconfig` + `mason` | LSP — only `clangd` and `lua_ls` are enabled by default |
| `telescope.nvim` | Fuzzy finder (`<leader>s*`) |
| `neo-tree.nvim` | File tree (`<Tab>` to open/close) |
| `mini.nvim` | ai/surround text objects + statusline |
| `nvim-treesitter` | Pinned to v0.9.3 (pre-v1 rewrite) |

## Indentation

Global default: tabs, tabstop=4. `guess-indent.nvim` is installed but `auto_cmd = false` — it won't auto-detect per file unless called manually.

## Adding plugins

Place a new file in `lua/custom/plugins/` returning a lazy.nvim plugin spec, or add entries to `lua/custom/plugins/init.lua`. The `{ import = 'custom/plugins' }` line in `init.lua` picks them up automatically.

To add a new LSP server: add it to the `servers` table in the `nvim-lspconfig` config block in `init.lua`. Mason will install it automatically.
