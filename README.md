# Neovim 0.13

Put this checkout in `%LOCALAPPDATA%\nvim` and run `nvim`. Git is required for the first launch. Install `fzf` and `rg` on PATH for file and text search.

`init.lua` loads the options, plugins and keymaps in `lua/config/`. Edit `lua/config/plugins.lua` to change the plugin list. [vim.pack](https://neovim.io/doc/user/pack.html#vim.pack) installs the revisions in `nvim-pack-lock.json`. Standalone Neovim loads mini.nvim, nvim-treesitter, fzf-lua, Oil and OneDarkPro. VSCode loads only the first two.

- `:packupdate` reviews plugin updates. Write the review buffer to apply or quit to cancel. Commit the resulting lockfile.
- `:TSInstall python rust typescript` installs selected parsers. Use `:TSUpdate` after updating nvim-treesitter. Building parsers needs a C compiler, the Tree-sitter CLI, tar and curl. See [requirements](https://github.com/nvim-treesitter/nvim-treesitter/tree/main#requirements).
- `:checkhealth vim.lsp` shows language server status. `lua/config/lsp.lua` enables servers found on PATH. See `lsp/` for commands and settings. There is no automatic server installation or format on save.
- `task test` checks startup, register replacement, native multicursors and VSCode mappings with a simulated host. Task is optional for normal use.

## Editing

The leader is comma. The local leader is Space. `Alt+p` finds files, `,/` searches text, `-` opens Oil and `Space u` opens the undo tree. `s` jumps to a labeled word. `Alt+,` and `Alt+.` grow and shrink syntax selections. `gRiw` replaces a word from the register. `ys`, `ds`, `cs` and visual `S` use mini.surround. In YAML, type `taskinit` and press `Ctrl+j` to expand the local snippet.

Normal `Q` still runs `@q`. Use `zq*` for cursors on all occurrences of a word, or visual `Q` for a cursor on each selected line. `Ctrl+l` clears active cursors or moves to the right pane. See `:help multicursor`.

## references

Kickstart
- https://github.com/nvim-lua/kickstart.nvim.git

Mr Jakob
- https://www.youtube.com/watch?v=g1gyYttzxcI

## useful

nvim releases:
https://github.com/neovim/neovim/releases/

point nvim to another directory:
```bash
export NVIM_APPNAME=nvim_new_dir
```

read file in hex
```bash
:%!xxd
```

```powershell
$env:NVIM_APPNAME = "nvim_new_dir"
```

## clone me

```powershell
git clone https://github.com/danielvie/nvim
```

## add remote

```powershell
git remove add origin git@github.com:danielvie/nvim.git
git fetch
```

## Brazilian Spelling

copy the `%LOCALAPPDATA%/nvim/spell/pt.utf-8.spl`
to `{nvim install path}/share/nvim/runtime/spell/`

```vim
set spell
set spelllang=en
```

```vim
set spell
set spelllang=pt
```

## VSCode

The [VSCode Neovim extension](https://github.com/vscode-neovim/vscode-neovim#multiple-cursors) provides `require("vscode")`. `Alt+d` and `gl` select the next match using VSCode's own selections. In visual line or block mode, `,mi`, `,mI`, `,ma` and `,mA` use the extension's built-in mappings. The old plugin's staged cursor commands `,mc`, `,mcc`, `[mc` and `]mc` are not available.

Examples for `keybindings.json`:
```json
  {
    "key": "ctrl+shift+l",
    "command": "vscode-neovim.send",
    "args": "<C-S-l>",
    "when": "editorTextFocus && neovim.init"
  },
  {
    "key": "alt+d",
    "command": "vscode-neovim.send",
    "args": "<A-d>",
    "when": "editorFocus && neovim.init"
  },
  {
    "key": "ctrl+y",
    "command": "acceptSelectedSuggestion",
    "when": "suggestWidgetVisible && textInputFocus",
  },
  {
    "key": "alt+x",
    "command": "workbench.action.closeActiveEditor"
  },
  {
    "key": "ctrl+h",
    "command": "workbench.action.focusLeftGroup",
  },
  {
    "key": "ctrl+l",
    "command": "workbench.action.focusRightGroup",
  },
  {
    "key": "ctrl+k",
    "command": "workbench.action.focusAboveGroup",
  },
  {
    "key": "ctrl+j",
    "command": "workbench.action.focusBelowGroup",
  },
  {
    "key": "alt+t",
    "command": "vscode-neovim.send",
    "args": "<a-t>",
    "when": "editorTextFocus && neovim.init"
  }
```

settings.json
```json
{
    "vscode-neovim.neovimExecutablePaths.win32": "C:/SANDBOX/APP/nvim-win64/bin/nvim.exe",
    "extensions.experimental.affinity": {
        "asvetliakov.vscode-neovim": 1
    },
},
```
