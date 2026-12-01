# vscode-config

Portable snapshot of my VS Code setup, tuned for a Primeagen-style workflow: Vim motions via `vscode-neovim`, Telescope-style search via `Code Telescope`, and fast file hopping via `VSCode Harpoon`.

## What's included

- **Vim motions**: [`asvetliakov.vscode-neovim`](https://marketplace.visualstudio.com/items?itemName=asvetliakov.vscode-neovim) (real Neovim backend)
- **Search**: [`guichina.code-telescope`](https://marketplace.visualstudio.com/items?itemName=guichina.code-telescope)
- **Harpoon**: built into [`guichina.code-telescope`](https://marketplace.visualstudio.com/items?itemName=guichina.code-telescope)
- VS Code `settings.json`, `keybindings.json`, and extension list

## Keybindings

Leader mappings below are configured in Neovim config (guarded by `vim.g.vscode`) so they work with `vscode-neovim`:

| Keys | Action |
|---|---|
| `<leader>sf` | Search files (Code Telescope) |
| `<leader>sg` | Search grep/workspace text (Code Telescope) |
| `<leader>a` | Add current file to Harpoon |
| `<leader>h` | Open Harpoon menu (Code Telescope) |
| `<leader>1..4` | Jump to Harpoon file 1-4 |
| `<leader>e` | Toggle file tree/sidebar |
| `<leader>fe` | Focus file explorer |

VS Code keybindings also include:

| Keys | Action |
|---|---|
| `Ctrl+E` / `Cmd+E` | Toggle sidebar/file tree |

> Note: `vscode-neovim` uses your Neovim install/config. The VSCode-specific leader mappings should live in your Neovim config inside a `if vim.g.vscode then ... end` block.

Example Neovim mapping block:

```lua
if vim.g.vscode then
  local vscode = require('vscode')
  local map = function(mode, lhs, cmd)
    vim.keymap.set(mode, lhs, function() vscode.action(cmd) end, { silent = true })
  end

  map('n', '<leader>sf', 'code-telescope.fuzzy.file')
  map('n', '<leader>sg', 'code-telescope.fuzzy.wsText')
  map('n', '<leader>a',  'code-telescope.harpoon.addFile')
  map('n', '<leader>h',  'code-telescope.fuzzy.harpoon')
  map('n', '<leader>1',  'code-telescope.harpoon.gotoFile1')
  map('n', '<leader>2',  'code-telescope.harpoon.gotoFile2')
  map('n', '<leader>3',  'code-telescope.harpoon.gotoFile3')
  map('n', '<leader>4',  'code-telescope.harpoon.gotoFile4')
  map('n', '<leader>e',  'workbench.action.toggleSidebarVisibility')
  map('n', '<leader>fe', 'workbench.files.action.focusFilesExplorer')
end
```

## Restoring on another machine

### macOS / Linux

```bash
git clone https://github.com/scott-cole/vs-code.git ~/dev/vscode-config
cd ~/dev/vscode-config
./restore.sh
```

`restore.sh` detects macOS vs Linux, backs up existing config, restores `User/`, and installs extensions from `extensions.txt`.

### Windows

Copy `User/` to `%APPDATA%\Code\User` manually, then install extensions from `extensions.txt`:

```powershell
Get-Content extensions.txt | ForEach-Object { code --install-extension $_ }
```

## After changing settings

### macOS / Linux

```bash
./sync.sh
git add -A && git commit -m "update vscode config" && git push
```

### Windows

Copy `%APPDATA%\Code\User\settings.json` and `keybindings.json` back into `User/`, update `extensions.txt` with `code --list-extensions | sort`, then commit and push.

## Notes

- **Neovim required** for `vscode-neovim`. Install Neovim and make sure `nvim` is on PATH, or set `vscode-neovim.neovimExecutablePaths.*` in settings.
- **Fonts not synced**. Install JetBrainsMono Nerd Font on each machine or the font setting will fall back.
- **Sign-ins not synced** (GitLens, Console Ninja, etc.).
- VS Code built-in Settings Sync is still useful for live sync; this repo is the portable/reviewable backup.
