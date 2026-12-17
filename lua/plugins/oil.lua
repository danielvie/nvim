require("oil").setup({
  view_options = { show_hidden = true },
  default_file_explorer = true,
  skip_confirm_for_simple_edits = true,
  columns = { "icon" },
})
vim.keymap.set("n", "-", "<cmd>Oil --float<cr>", { desc = "Open file explorer in Oil" })
