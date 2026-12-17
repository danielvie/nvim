local jump = require("mini.jump2d")
jump.setup({
  mappings = { start_jumping = "s" },
  spotter = jump.builtin_opts.word_start.spotter,
  view = { n_steps_ahead = 1 },
})

local function jump_colors()
  vim.api.nvim_set_hl(0, "MiniJump2dSpot", { fg = "#c24038", nocombine = true })
  vim.api.nvim_set_hl(0, "MiniJump2dSpotAhead", { link = "MiniJump2dSpot" })
  vim.api.nvim_set_hl(0, "MiniJump2dSpotUnique", { link = "MiniJump2dSpot" })
end
jump_colors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = jump_colors })

-- Keep gR for replacement and leave Neovim's gr LSP mappings alone.
require("mini.operators").setup({
  replace = { prefix = "gR" },
  evaluate = { prefix = "" },
  exchange = { prefix = "" },
  multiply = { prefix = "" },
  sort = { prefix = "" },
})

-- :help MiniSurround-vim-surround-config
require("mini.surround").setup({
  mappings = {
    add = "ys", delete = "ds", replace = "cs",
    find = "", find_left = "", highlight = "", suffix_last = "", suffix_next = "",
  },
  search_method = "cover_or_next",
})
vim.keymap.del("x", "ys")
vim.keymap.set("x", "S", [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true })
vim.keymap.set("n", "yss", "ys_", { remap = true })

if not vim.g.vscode then
  require("mini.icons").setup()
  require("mini.diff").setup()
  require("mini.pairs").setup()
  local snippets = require("mini.snippets")
  snippets.setup({ snippets = { snippets.gen_loader.from_lang() } })
end
