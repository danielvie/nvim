-- Native completion uses Ctrl+y to accept. See :help lsp-completion.
vim.opt.completeopt = { "menuone", "noselect", "popup" }

vim.diagnostic.config({ virtual_text = true, severity_sort = true })
vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("NativeLsp", { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if not client then
      return
    end

    if client:supports_method("textDocument/completion", event.buf) then
      vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
    end

    local function map(method, mode, lhs, rhs, desc)
      if client:supports_method("textDocument/" .. method, event.buf) then
        vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, silent = true, nowait = true, desc = desc })
      end
    end

    map("definition", "n", "gd", vim.lsp.buf.definition, "Goto Definition")
    map("references", "n", "gr", vim.lsp.buf.references, "References")
    map("implementation", "n", "gI", vim.lsp.buf.implementation, "Goto Implementation")
    map("typeDefinition", "n", "gy", vim.lsp.buf.type_definition, "Goto Type Definition")
    map("declaration", "n", "gD", vim.lsp.buf.declaration, "Goto Declaration")
    map("signatureHelp", "n", "gK", vim.lsp.buf.signature_help, "Signature Help")
    map("signatureHelp", "i", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
    map("codeAction", { "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
    map("rename", "n", "<leader>cr", vim.lsp.buf.rename, "Rename")
    map("formatting", "n", "<leader>cf", vim.lsp.buf.format, "Format buffer")
  end,
})

for _, name in ipairs({
  "ty",
  "ruff",
  "rust_analyzer",
  "clangd",
  "vtsls",
  "tailwindcss",
  "texlab",
  "lua_ls",
  "matlab_ls",
}) do
  local config = vim.lsp.config[name]
  if vim.fn.executable(config.cmd[1]) == 1 then
    vim.lsp.enable(name)
  end
end
