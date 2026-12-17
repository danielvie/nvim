assert(vim.v.errmsg == "", vim.v.errmsg)
assert(vim.g.mapleader == "," and vim.g.maplocalleader == " ")
assert(vim.fn.exists(":Lazy") == 0)
local active = {}
for _, plugin in ipairs(vim.pack.get()) do
  if plugin.active then active[plugin.spec.name] = true end
end
assert(active["mini.nvim"] and active["nvim-treesitter"])
assert(vim.tbl_count(active) == (vim.g.vscode and 2 or 5))
assert(vim.fn.maparg("Q", "n") == "@q")
assert(vim.fn.maparg("<A-,>", "n") ~= "")

if vim.g.vscode then
  assert(vim.fn.exists(":Oil") == 0 and vim.fn.exists(":FzfLua") == 0)
  local vscode = require("vscode")
  local action
  vscode.with_insert = function(callback) callback() end
  vscode.action = function(command) action = command end
  for key, expected in pairs({
    ["<M-d>"] = "editor.action.addSelectionToNextFindMatch",
    gl = "editor.action.addSelectionToNextFindMatch",
    ["<C-S-l>"] = "editor.action.selectHighlights",
  }) do
    for _, mode in ipairs({ "n", "x", "i" }) do
      action = nil
      vim.fn.maparg(key, mode, false, true).callback()
      assert(action == expected, key)
    end
  end
  print("VSCode mappings OK (mock host)")
else
  assert(vim.g.colors_name == "onedark")
  assert(vim.fn.exists(":Oil") == 2 and vim.fn.exists(":FzfLua") == 2)
  assert(vim.fn.maparg("<A-p>", "n") ~= "")
  vim.o.clipboard = ""
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { "before rest" })
  vim.api.nvim_win_set_cursor(0, { 1, 0 })
  vim.fn.setreg("a", "after")
  vim.cmd.normal('"agRiw')
  assert(vim.api.nvim_get_current_line() == "after rest" and vim.fn.getreg("a") == "after")
  vim.api.nvim_set_current_line("word word word")
  vim.cmd("silent normal 0zq*")
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  assert(#vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, {}) > 1)
  vim.cmd.normal(vim.keycode("<C-l>"))
  assert(#vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, {}) == 0)
  print("Standalone startup, register replacement and multicursors OK")
end
assert(vim.v.errmsg == "", vim.v.errmsg)
