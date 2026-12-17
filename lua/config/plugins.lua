-- vim.pack installs the locked revisions. Updates are manual (:packupdate).
local plugins = {
  "https://github.com/nvim-mini/mini.nvim",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
}

if not vim.g.vscode then
  vim.list_extend(plugins, {
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/stevearc/oil.nvim",
    "https://github.com/olimorris/onedarkpro.nvim",
  })
end

vim.pack.add(plugins)

if not vim.g.vscode then
  vim.cmd.colorscheme("onedark")
  vim.api.nvim_set_hl(0, "Visual", { bg = "#115577", fg = "white" })
end

require("plugins.mini")
if not vim.g.vscode then
  require("plugins.oil")
  require("plugins.fzf-lua")
  require("plugins.nvim-treesitter")
end
