# Neovim config (lowlevel)

A lean, fast Neovim setup for learning C (and Zig later). It uses native `vim.pack`, native LSP and no Python.

Tested on Ubuntu with Neovim 0.12.

## 1. Install with apt

```bash
sudo apt install -y build-essential gdb git curl unzip ripgrep stow
```

| Package | Why it is needed |
|---|---|
| `build-essential` | gcc, g++ and make. It compiles your C code and the telescope-fzf-native build. |
| `gdb` | Debugger, used through termdebug. |
| `git` | `vim.pack` downloads plugins with git, and gitsigns needs it. |
| `curl` | Used by Mason and blink.cmp to download binaries. |
| `unzip` | Mason needs it to unpack tools such as clangd. |
| `ripgrep` | Telescope uses it for `find_files` and `live_grep`. |
| `stow` | Symlinks the dotfiles into `~/.config`. |

### Optional

```bash
sudo apt install -y valgrind bear
```

- `valgrind` finds memory leaks and invalid reads in C programs.
- `bear` generates `compile_commands.json` for Makefile projects (`bear -- make`).

## 2. Not available through apt

| Tool | Where to get it |
|---|---|
| Neovim 0.12+ | Official release tarball from the neovim GitHub releases. |
| tree-sitter CLI (0.26+) | Binary from the tree-sitter GitHub releases. The apt version is too old. Check it with `tree-sitter --version`. |
| JetBrainsMono Nerd Font | nerdfonts.com, then set it as the terminal font. |
| Ghostty | ghostty.org |
| Zig and ZLS (later) | ziglang.org and the zigtools/zls releases. Both versions must match. |

## 3. Installed by Mason (automatic)

Mason downloads these on first start, so nothing needs apt:

- `clangd`: C and C++ language server. It also formats C through its built-in clang-format.
- `stylua`: Lua formatter.

`clang-format` is deliberately not installed separately, because Mason installs it through Python.

## 4. Setup

```bash
cd ~/dotfile
stow nvim clang
nvim
```

On the first start, wait a few seconds. `vim.pack` installs the plugins, Mason installs its tools and treesitter compiles its parsers. Leave nvim open until Mason finishes, because closing it aborts the install.

## 5. Project files for clangd

Put a `compile_flags.txt` next to your C files:

```
-Wall
-Wextra
-std=c17
```

Your formatting style lives in `~/.clang-format`:

```yaml
BasedOnStyle: LLVM
IndentWidth: 4
```

## 6. Health checks

```
:checkhealth vim.lsp
:checkhealth nvim-treesitter
:checkhealth blink.cmp
:ConformInfo
:Mason
```

Startup time:

```bash
nvim --startuptime /tmp/s.log +q
```
