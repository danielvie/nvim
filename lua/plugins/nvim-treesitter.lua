-- Install languages explicitly with :TSInstall. Neovim provides the highlighter and folds.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(event)
    local lang = vim.treesitter.language.get_lang(event.match)
    if not lang or not vim.treesitter.language.add(lang) then
      return
    end
    if vim.treesitter.query.get(lang, "highlights") then
      vim.treesitter.start(event.buf, lang)
    end
    if vim.treesitter.query.get(lang, "folds") then
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldmethod = "expr"
    end
    if vim.treesitter.query.get(lang, "indents") then
      vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
