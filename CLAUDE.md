# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Lua-based Neovim configuration using [Lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager. The entry point is `init.lua`; all plugin specs live in `lua/plugins/` and are auto-imported by Lazy.

## Structure

- `init.lua` — global options, leader key (`<Space>`), diagnostic config, Lazy bootstrap
- `lua/plugins/` — one file per plugin (or related group); Lazy reads all files here automatically
- `lua/keymaps.lua` — custom keymaps loaded from `init.lua`
- `lua/autocmds.lua` — autocommands (yank highlight, terminal behavior)
- `ftplugin/quarto.lua` — Quarto-specific keymaps and REPL bindings

## Plugin Architecture

Lazy.nvim bootstraps itself on first launch (cloned to `~/.local/share/nvim/site/pack/lazy/opt/lazy.nvim`). Plugins are lazy-loaded by event, filetype, or keymap where possible. Lock file is `lazy-lock.json`.

**Tooling managed via Mason** (`:Mason`): LSP servers, formatters, and linters are installed through Mason/mason-lspconfig/mason-tool-installer — not system packages.

## LSP Setup (`lua/plugins/lspconfig.lua`)

| Language | Server(s) |
|---|---|
| Lua | `lua_ls` |
| Python | `pyright` (type checking off) + `ruff` (linting, hover disabled) |
| C/C++ | `clangd` |
| Arduino | `arduino_language_server` |
| Markdown | `markdownlint` |

Python virtualenv path is `.venv/bin/python`. Code execution uses `uv run $file` via code_runner.

## Formatting & Linting

- **conform.nvim**: format on save — Lua uses `stylua`, Python uses `isort` + `autopep8`
- **nvim-lint**: lint on BufEnter/BufWrite — Markdown uses `markdownlint`, Python uses `ruff`
- Lua style: 160-col width, 2-space indent, single quotes (`.stylua.toml`)

## Quarto / Scientific Computing Workflow

`ftplugin/quarto.lua` provides a Quarto+IPython REPL workflow using vim-slime:
- `<leader>ci` — open IPython REPL in split
- `<leader>p` / `<leader>P` — send current cell / send and advance
- `<leader>py` — insert Python code block
- `<leader>cl` / `<leader>cr` — clear / reset REPL

Cell delimiter is triple backtick. otter.nvim provides LSP completion inside code blocks in markdown/quarto files.

## Key Global Keymaps

Defined in `lua/keymaps.lua`:
- `<leader>v` / `<leader>h` — vertical / horizontal split
- `<leader>df` — floating diagnostic window
- `<Ctrl-h/j/k/l>` — navigate splits (works in terminal too)
- `<Ctrl-Arrow>` — resize splits
- `<Tab>` / `<S-Tab>` — next / previous tab

LSP keymaps are set in the `on_attach` callback in `lspconfig.lua` (gd, gr, K, \<leader\>rn, etc.).

## Adding a Plugin

Create a new file in `lua/plugins/` returning a Lazy spec table. Lazy picks it up automatically on next start. Follow the lazy-loading patterns already in use (event/ft/keys).
