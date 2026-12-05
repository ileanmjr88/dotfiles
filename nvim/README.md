# Neovim cheat sheet

My AstroNvim setup as a full IDE for TypeScript, Go, Python and C/C++.

`<Leader>` is **Space**. Forgot a key? Press `<Leader>` and wait: which-key lists
everything. `<Leader>fk` searches all keymaps by name.

**Right-click** shortcuts are there while learning: each entry below says its
keyboard equivalent. The goal is to stop needing them.

| Right-click entry | Where | Keyboard |
|---|---|---|
| Run Test | test files | `<Leader>Tt` |
| Run All Tests in File | test files | `<Leader>Tf` |
| Watch Tests in File | test files | `<Leader>TWf` |
| Show Test Output | test files | `<Leader>To` |
| Toggle Test Summary | test files | `<Leader>T<CR>` |
| Toggle Breakpoint | JS/TS, Go, Python, C/C++, Rust | `<Leader>db` or `F9` |
| Markdown Preview | `.md` files | `<Leader>mp` |

## Files and search

| Key | Action |
|---|---|
| `<Leader>ff` | find files |
| `<Leader>fw` | search text in project (live grep) |
| `<Leader>fc` | search word under cursor |
| `<Leader>fb` | open buffers |
| `<Leader>fo` | recent files |
| `<Leader>f<CR>` | resume last search |
| `<Leader>e` | file tree (neo-tree) |
| `]b` / `[b` | next / previous buffer |
| `<Leader>c` | close buffer |

Project-wide replace: `<Leader>fw`, search, `<C-q>` sends results to the quickfix
list, then `:cdo s/old/new/g | update`.

## Code (LSP)

| Key | Action |
|---|---|
| `gd` | go to definition |
| `gy` | go to type definition |
| `gI` | go to implementation |
| `gs` | go to source definition (TS only, skips `.d.ts`) |
| `K` | hover docs |
| `gK` / `<Leader>lh` | signature help |
| `<Leader>lr` | rename symbol |
| `<Leader>la` | code action (quick fix, imports, …) |
| `<Leader>lf` | format file |
| `<Leader>lR` | find references |
| `<Leader>ls` / `<Leader>lG` | symbols in file / workspace |
| `<Leader>lS` | symbols outline (aerial) |
| `<Leader>lv` | pick Python virtualenv |
| `]d` / `[d` | next / previous diagnostic |
| `]e` / `[e` | next / previous error |
| `<Leader>ld` | show diagnostic under cursor |

## Problems panel (trouble)

| Key | Action |
|---|---|
| `<Leader>xx` | diagnostics in this file |
| `<Leader>xX` | diagnostics in whole workspace |
| `<Leader>xt` | TODO / FIXME list |

## Tests (neotest)

Works for vitest, jest, pytest, Go and C/C++ (CTest; build with `:CMakeBuild` first).

| Key | Action |
|---|---|
| `<Leader>Tt` | run nearest test |
| `<Leader>Tf` | run all tests in file |
| `<Leader>Tp` | run all tests in project |
| `<Leader>Td` | **debug** nearest test (stops at breakpoints) |
| `<Leader>T<CR>` | test summary tree |
| `<Leader>To` / `<Leader>TO` | output popup / output window |
| `<Leader>TWt` / `<Leader>TWf` | watch test / file (re-run on save) |
| `]T` / `[T` | next / previous test |

Inside the summary window: `r` run, `d` debug, `o` output, `i` jump to test,
`m` mark + `R` run marked, `J` / `K` next / previous failed, `<CR>` expand.

## Debugger (nvim-dap)

Set a breakpoint, then `<Leader>Td` to debug a test (or `F5` to start a debug config).

| Key | F-key | Action |
|---|---|---|
| `<Leader>db` | `F9` | toggle breakpoint |
| `<Leader>dC` | `Shift-F9` | conditional breakpoint |
| `<Leader>dB` | | clear all breakpoints |
| `<Leader>dc` | `F5` | start / continue |
| `<Leader>do` | `F10` | step over |
| `<Leader>di` | `F11` | step into |
| `<Leader>dO` | `Shift-F11` | step out |
| `<Leader>ds` | | run to cursor |
| `<Leader>dh` | | value under cursor |
| `<Leader>du` | | toggle debugger UI panels |
| `<Leader>dR` | | toggle REPL |
| `<Leader>dr` | `Ctrl-F5` | restart |
| `<Leader>dQ` | `Shift-F5` | stop |

## Git

| Key | Action |
|---|---|
| `<Leader>gg` | **lazygit** (stage, commit, branch, push). `?` inside shows its keys |
| `<Leader>gv` / `<Leader>gV` | diffview open / close: all changes, or merge conflicts |
| `<Leader>gh` | history of current file |
| `<Leader>gH` | history of repo |
| `<Leader>gb` | branches |
| `<Leader>go` | open file on GitHub |
| `]g` / `[g` | next / previous changed hunk (gitsigns) |

## Tasks (overseer)

| Key | Action |
|---|---|
| `<Leader>Mr` | run a task: npm scripts, Makefile targets, go, … |
| `<Leader>Mt` | task list + output |
| `<Leader>Mc` | run any shell command as a task |

## HTTP requests (rest.nvim)

Postman in a text file. Example: [`examples/api.http`](examples/api.http).

| Key | Action |
|---|---|
| `<Leader>rr` | send request under cursor |
| `<Leader>rl` | re-send last request |
| `L` / `H` | in the result window: next / previous tab (Response, Headers, Cookies, Statistics) |

Keep tokens out of git: use `{{token}}` in the `.http` file, set it in a
gitignored `.env`, pick it with `:Rest env`.

## Terminal

| Key | Action |
|---|---|
| `F7` / `<Leader>tf` | floating terminal |
| `<Leader>th` / `<Leader>tv` | terminal in horizontal / vertical split |
| `<Leader>tn` / `<Leader>tp` | node / python REPL |

## Editing

| Key | Action |
|---|---|
| `<C-l>` (insert mode) | jump past closing bracket / quote |
| `<C-n>` | multi-cursor: select word, again for next match |
| `<C-Up>` / `<C-Down>` | add cursor above / below |
| `<Leader>ua` | toggle auto-pairs |
| `<Leader>uw` | toggle line wrap |
| `<Leader>uZ` | zen mode |

Files auto-save (auto-save.nvim).

## Setup notes

- Install: see the [repo README](../README.md). On Debian run
  `sudo ./install-deps-debian.sh` first.
- After pulling changes: `:Lazy restore` installs the exact plugin versions in
  `lazy-lock.json`. `:Mason` shows language servers / debuggers.
- `:checkhealth astronvim` if something seems missing.
