return {
  cmd = { "tailwindcss-language-server", "--stdio" },
  filetypes = {
    "html", "css", "less", "postcss", "sass", "scss", "stylus",
    "javascript", "javascriptreact", "typescript", "typescriptreact",
    "astro", "vue", "svelte", "templ", "php", "blade", "heex", "htmldjango",
  },
  root_markers = {
    { "tailwind.config.js", "tailwind.config.cjs", "tailwind.config.mjs", "tailwind.config.ts" },
    { "postcss.config.js", "postcss.config.cjs", "postcss.config.mjs", "postcss.config.ts" },
    "package.json",
    ".git",
  },
  workspace_required = true,
  settings = {
    tailwindCSS = {
      classFunctions = { "cva", "cx" },
      experimental = {
        classRegex = { '[cls|className]\\s\\:\\=\\s"([^\"]*)' },
      },
      includeLanguages = { templ = "html", heex = "phoenix-heex" },
    },
  },
}
