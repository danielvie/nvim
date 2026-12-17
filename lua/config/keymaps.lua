local map = vim.keymap.set

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<A-x>", "<cmd>bd<cr>", { desc = "Delete buffer" })
map("n", "<leader>0", "<cmd>cd %:p:h<cr>", { desc = "Set root folder" })
map("n", "<A-t>", "ggVG", { desc = "Select all" })
map("x", "p", '"_dP', { desc = "Paste without replacing the register" })

-- Q remains the macro shortcut, not Neovim 0.13's default cursor toggle.
map("n", "Q", "@q")
map("n", "W", "@w")
map("n", "E", "@e")
map("o", "L", "$")
map("o", "H", "^")
map("x", "J", ":m '>+1<cr>gv=gv", { silent = true })
map("x", "K", ":m '<-2<cr>gv=gv", { silent = true })

local function expand_node()
  vim.treesitter.select("parent")
end
local function shrink_node()
  vim.treesitter.select("child")
end
map({ "n", "x" }, "<A-,>", expand_node, { desc = "Expand syntax selection" })
map("x", "<A-.>", shrink_node, { desc = "Shrink syntax selection" })
map({ "n", "x" }, "<C-Space>", expand_node)
map("n", "<leader><CR>", expand_node)
map("x", "<CR>", expand_node)
map("x", "<BS>", shrink_node)
map("x", "an", function() vim.lsp.buf.selection_range("outer") end)
map("x", "in", function() vim.lsp.buf.selection_range("inner") end)

if vim.g.vscode then
  require("config.vscode")
  return
end

map("n", "R", "za", { desc = "Toggle fold" })
map("n", "H", "<cmd>bprevious<cr>")
map("n", "L", "<cmd>bnext<cr>")
map("n", "<leader>bb", "<cmd>buffer #<cr>")
map("n", "<leader>bd", "<cmd>bdelete<cr>")
map("n", "<leader>-", "<C-w>s")
map("n", "<leader>|", "<C-w>v")
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", function()
  -- Ctrl-L clears native multicursors while a session is active.
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  local cursors = vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 })
  if #cursors > 0 then
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
    vim.cmd.nohlsearch()
  else
    vim.cmd.wincmd("l")
  end
end)
map("n", "<Esc>", "<cmd>nohlsearch<cr><Esc>")
map("n", "<localleader>u", "<cmd>packadd nvim.undotree<cr><cmd>Undotree<cr>", { desc = "Undo tree" })
