local vscode = require("vscode")
local map = vim.keymap.set

local function action(key, command, opts)
  map("n", key, function()
    vscode.action(command, opts)
  end, { desc = command })
end

action("zm", "editor.foldAllExcept")
action("zr", "editor.unfoldAll")
action("R", "editor.toggleFoldRecursively")
action("<leader>ks", "workbench.action.openGlobalKeybindings")
action("<leader>v", "runInTerminal.run", { args = { name = "r" } })
action("]d", "editor.action.marker.next")
action("[d", "editor.action.marker.prev")
action("<leader>a", "vscode-harpoon.addEditor")
action("<leader>e", "vscode-harpoon.editEditors")
action("<localleader>td", "todo.toggleDone")
action("<localleader>tc", "todo.toggleCancelled")
action("<localleader>ts", "todo.toggleStart")
action("<localleader>tu", "todo.toggleBox")
action("H", "workbench.action.previousEditor")
action("L", "workbench.action.nextEditor")
action("T", "workbench.action.terminal.toggleTerminal")

-- Let VSCode own the selections and insert mode.
-- https://github.com/vscode-neovim/vscode-neovim#vscodewith_insertcallback-ms
local function selection(key, command)
  map({ "n", "x", "i" }, key, function()
    vscode.with_insert(function()
      vscode.action(command)
    end)
  end, { desc = command })
end
selection("<M-d>", "editor.action.addSelectionToNextFindMatch")
selection("gl", "editor.action.addSelectionToNextFindMatch")
selection("<C-S-l>", "editor.action.selectHighlights")
for _, key in ipairs({ "mi", "mI", "ma", "mA" }) do
  map("x", "<leader>" .. key, key, { remap = true })
end

-- LaTeX
map("x", "<leader>lb", "c\\textbf{}<esc>P")
map("x", "<leader>lv", "c\\verb||<esc>P")
map("n", "<leader>lq", "_100lbi<CR><ESC>")
