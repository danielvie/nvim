return {
  cmd = { "texlab" },
  filetypes = { "tex", "plaintex", "bib" },
  root_markers = { { ".latexmkrc", "latexmkrc", ".texlabroot", "texlabroot", "Tectonic.toml" }, ".git" },
  settings = {
    texlab = {
      build = { onSave = false, forwardSearchAfter = false },
      forwardSearch = {
        executable = "SumatraPDF.exe",
        args = { "-reuse-instance", "%p", "-forward-search", "%f", "%l" },
      },
    },
  },
}
