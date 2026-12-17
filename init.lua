require("config.options")
require("config.plugins")
require("config.keymaps")

if not vim.g.vscode then
  require("config.autocmds")
  require("config.lsp")
end
