return {
  cmd = { "clangd", "--header-insertion=never", "--compile-commands-dir=build" },
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  root_markers = { ".clangd", "compile_commands.json", "compile_flags.txt", ".git" },
  init_options = { fallbackFlags = { "-I", "main/include" } },
  get_language_id = function(_, filetype)
    return ({ objc = "objective-c", objcpp = "objective-cpp", cuda = "cuda-cpp" })[filetype] or filetype
  end,
}
