-- VS Code (vscode-neovim) integration
-- Source/require this from your Neovim config.
-- Also guard heavy UI plugins with: cond = not vim.g.vscode
if not vim.g.vscode then return end

local vscode = require('vscode')
local map = function(mode, lhs, cmd)
  vim.keymap.set(mode, lhs, function() vscode.action(cmd) end, { silent = true })
end

map('n', '<leader>sf', 'code-telescope.fuzzy.file')
map('n', '<leader>sg', 'code-telescope.fuzzy.wsText')
map('n', '<leader>a', 'code-telescope.harpoon.addFile')
map('n', '<leader>h', 'code-telescope.fuzzy.harpoon')
map('n', '<leader>1', 'code-telescope.harpoon.gotoFile1')
map('n', '<leader>2', 'code-telescope.harpoon.gotoFile2')
map('n', '<leader>3', 'code-telescope.harpoon.gotoFile3')
map('n', '<leader>4', 'code-telescope.harpoon.gotoFile4')
map('n', '<leader>e', 'workbench.action.toggleSidebarVisibility')
map('n', '<leader>fe', 'workbench.files.action.focusFilesExplorer')
map('n', '<leader>j', 'workbench.action.terminal.toggleTerminal')
