local fzf = require("fzf-lua")
local actions = fzf.actions

-- Prefer the deepest LSP workspace, then project markers, then the current cwd.
local function project_root(buf)
    local file = vim.api.nvim_buf_get_name(buf)
    local root
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
        local roots = { client.root_dir }
        for _, workspace in ipairs(client.workspace_folders or {}) do
            roots[#roots + 1] = vim.uri_to_fname(workspace.uri)
        end
        for _, path in ipairs(roots) do
            path = vim.fs.normalize(path)
            if file ~= "" and vim.fs.relpath(path, file) and (not root or #path > #root) then
                root = path
            end
        end
    end
    return root or vim.fs.root(file ~= "" and file or vim.fn.getcwd(), { ".git", "lua" }) or vim.fn.getcwd()
end

local function pick(name, opts)
    return function()
        local options = vim.deepcopy(opts or {})
        options.cwd = options.cwd or (options.root == false and vim.fn.getcwd() or project_root(0))
        fzf[name](options)
    end
end

local function toggle_root(_, ctx)
    local opts = vim.deepcopy(ctx.__call_opts)
    opts.root = opts.root == false
    opts.cwd = opts.root and project_root(ctx.__CTX.bufnr) or vim.fn.getcwd()
    opts.resume = true
    ctx.__call_fn(opts)
end
fzf.config.set_action_helpstr(toggle_root, "toggle-root-dir")

local img_previewer
for _, previewer in ipairs({
    { "ueberzug" },
    { "chafa", "{file}", "--format=symbols" },
    { "viu", "-b" },
}) do
    if vim.fn.executable(previewer[1]) == 1 then
        img_previewer = previewer
        break
    end
end

-- See fzf-lua's :help fzf-lua-setup and :help fzf-lua-opts-setup.ui_select.
fzf.setup({
    "default-title",
    fzf_colors = true,
    fzf_opts = { ["--no-scrollbar"] = true },
    defaults = {
        prompt = " ",
        formatter = "path.dirname_first",
        file_icons = false,
    },
    keymap = {
        fzf = {
            true,
            ["ctrl-q"] = "select-all+accept",
            ["ctrl-u"] = "half-page-up",
            ["ctrl-d"] = "half-page-down",
            ["ctrl-x"] = "jump",
            ["ctrl-f"] = "preview-page-down",
            ["ctrl-b"] = "preview-page-up",
        },
        builtin = {
            true,
            ["<c-f>"] = "preview-page-down",
            ["<c-b>"] = "preview-page-up",
        },
    },
    actions = {
        files = {
            true,
            ["ctrl-r"] = toggle_root,
            ["alt-c"] = toggle_root,
        },
    },
    previewers = {
        builtin = {
            extensions = {
                png = img_previewer,
                jpg = img_previewer,
                jpeg = img_previewer,
                gif = img_previewer,
                webp = img_previewer,
            },
            ueberzug_scaler = "fit_contain",
            treesitter = { context = false },
            render_markdown = { enabled = false },
            snacks_image = { enabled = false },
        },
    },
    winopts = {
        width = 0.8,
        height = 0.8,
        row = 0.5,
        col = 0.5,
        preview = { scrollchars = { "┃", "" } },
    },
    files = {
        cwd_prompt = false,
        actions = {
            ["alt-i"] = { actions.toggle_ignore },
            ["alt-h"] = { actions.toggle_hidden },
        },
    },
    grep = {
        actions = {
            ["alt-i"] = { actions.toggle_ignore },
            ["alt-h"] = { actions.toggle_hidden },
        },
    },
    lsp = {
        symbols = {
            symbol_fmt = function(s)
                return s:lower() .. "\t"
            end,
            child_prefix = false,
        },
        code_actions = {
            previewer = vim.fn.executable("delta") == 1 and "codeaction_native" or nil,
        },
    },
})

fzf.register_ui_select(function(opts, items)
    local winopts = {
        title = " " .. vim.trim((opts.prompt or "Select"):gsub("%s*:%s*$", "")) .. " ",
        title_pos = "center",
        width = 0.5,
        height = math.floor(math.min(vim.o.lines * 0.8, #items + 2) + 0.5),
    }
    if opts.kind == "codeaction" then
        winopts.layout = "vertical"
        winopts.height = math.floor(math.min(vim.o.lines * 0.8 - 16, #items + 2) + 0.5) + 16
        winopts.preview = {
            layout = "vertical",
            vertical = "down:15,border-top",
            hidden = #vim.lsp.get_clients({ bufnr = 0, name = "vtsls" }) > 0 and "hidden" or nil,
        }
    end
    return { prompt = " ", winopts = winopts }
end)

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("PersonalFzfMappings", { clear = true }),
    pattern = "fzf",
    callback = function(event)
        for _, key in ipairs({ "<c-j>", "<c-k>" }) do
            vim.keymap.set("t", key, key, { buffer = event.buf, nowait = true })
        end
    end,
})

local mappings = {
    { "<leader>,", "<cmd>FzfLua buffers sort_mru=true sort_lastused=true<cr>", desc = "Switch Buffer" },
    { "<leader>/", pick("live_grep"), desc = "FZF: Grep (Root Dir)" },
    { "<leader>:", "<cmd>FzfLua command_history<cr>", desc = "FZF: Command History" },
    { "<leader><space>", pick("files"), desc = "FZF: Find Files (Root Dir)" },
    -- find
    { "<leader>fb", "<cmd>FzfLua buffers sort_mru=true sort_lastused=true<cr>", desc = "FZF: Buffers" },
    { "<leader>fc", pick("files", { cwd = vim.fn.stdpath("config") }), desc = "FZF: Find Config File" },
    { "<localleader>fc", pick("files", { cwd = vim.fn.stdpath("config") }), desc = "FZF: Find Config File" },
    { "<leader>ff", pick("files"), desc = "FZF: Find Files (Root Dir)" },
    { "<a-p>", pick("files"), desc = "FZF: Find Files (Root Dir)" },
    { "<leader>fF", pick("files", { root = false }), desc = "FZF: Find Files (cwd)" },
    { "<leader>fg", "<cmd>FzfLua git_files<cr>", desc = "FZF: Find Files (git-files)" },
    { "<leader>fo", "<cmd>FzfLua oldfiles<cr>", desc = "FZF: Find Old files" },
    { "<leader>fR", pick("oldfiles", { root = false }), desc = "FZF: Recent (cwd)" },
    -- spell
    { "<localleader>su", "<cmd>FzfLua spell_suggest<cr>", desc = "FZF: Spell Suggest" },
    -- git
    { "<leader>gc", "<cmd>FzfLua git_commits<cr>", desc = "FZF: Commits" },
    { "<leader>gs", "<cmd>FzfLua git_status<cr>", desc = "FZF: Status" },
    -- search
    { '<leader>s"', "<cmd>FzfLua registers<cr>", desc = "FZF: Registers" },
    { "<leader>sa", "<cmd>FzfLua autocmds<cr>", desc = "FZF: Auto Commands" },
    { "<leader>sb", "<cmd>FzfLua grep_curbuf<cr>", desc = "FZF: Buffer" },
    { "<leader>sc", "<cmd>FzfLua command_history<cr>", desc = "FZF: Command History" },
    { "<leader>sC", "<cmd>FzfLua commands<cr>", desc = "FZF: Commands" },
    { "<leader>sd", "<cmd>FzfLua diagnostics_document<cr>", desc = "FZF: Document Diagnostics" },
    { "<leader>sD", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "FZF: Workspace Diagnostics" },
    { "<leader>sg", pick("live_grep"), desc = "FZF: Grep (Root Dir)" },
    { "<leader>sG", pick("live_grep", { root = false }), desc = "FZF: Grep (cwd)" },
    { "<leader>sh", "<cmd>FzfLua help_tags<cr>", desc = "FZF: Help Pages" },
    { "<leader>sH", "<cmd>FzfLua highlights<cr>", desc = "FZF: Search Highlight Groups" },
    { "<leader>sj", "<cmd>FzfLua jumps<cr>", desc = "FZF: Jumplist" },
    { "<leader>sk", "<cmd>FzfLua keymaps<cr>", desc = "FZF: Key Maps" },
    { "<leader>sl", "<cmd>FzfLua loclist<cr>", desc = "FZF: Location List" },
    { "<leader>sM", "<cmd>FzfLua man_pages<cr>", desc = "FZF: Man Pages" },
    { "<leader>sm", "<cmd>FzfLua marks<cr>", desc = "FZF: Jump to Mark" },
    { "<leader>sR", "<cmd>FzfLua resume<cr>", desc = "FZF: Resume" },
    { "<leader>sq", "<cmd>FzfLua quickfix<cr>", desc = "FZF: Quickfix List" },
    { "<leader>sw", pick("grep_cword"), desc = "FZF: Word (Root Dir)" },
    { "<leader>sW", pick("grep_cword", { root = false }), desc = "FZF: Word (cwd)" },
    { "<leader>sw", pick("grep_visual"), mode = "v", desc = "FZF: Selection (Root Dir)" },
    { "<leader>sW", pick("grep_visual", { root = false }), mode = "v", desc = "FZF: Selection (cwd)" },
    { "<leader>uC", pick("colorschemes"), desc = "FZF: Colorscheme with Preview" },
    { "<leader>ss", fzf.lsp_document_symbols, desc = "Goto Symbol" },
    { "<leader>sS", fzf.lsp_live_workspace_symbols, desc = "Goto Symbol (Workspace)" },
}
for _, mapping in ipairs(mappings) do
    vim.keymap.set(mapping.mode or "n", mapping[1], mapping[2], { desc = mapping.desc, silent = true })
end
