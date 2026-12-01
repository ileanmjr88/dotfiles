-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
--
-- This file is the single source of truth for: line numbers, whitespace rendering,
-- and VS Code-style keymaps. (Consolidated here on purpose — one opts table.)

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- disable features on very large files
      autopairs = true, -- enable autopairs at start (ultimate-autopair drives this)
      cmp = true, -- enable completion at start (blink.cmp)
      diagnostics = { virtual_text = true, virtual_lines = false },
      highlighturl = true,
      notifications = true,
    },
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        -- ── Line numbers ────────────────────────────────────────────────
        -- Absolute numbers only, so the gutter matches LSP / error line numbers.
        number = true, -- show the absolute line number
        relativenumber = false, -- no relative numbers (was the cause of the mismatch)

        -- ── Whitespace rendering ────────────────────────────────────────
        -- Make tabs and trailing spaces visible.
        list = true,
        listchars = {
          tab = "» ", -- show tabs as »
          trail = "·", -- show trailing spaces as ·
          nbsp = "␣", -- show non-breaking spaces as ␣
        },

        spell = false,
        signcolumn = "yes",
        wrap = false,
      },
      g = { -- vim.g.<key>
        -- NOTE: `mapleader` / `maplocalleader` are set in `lua/lazy_setup.lua`, not here.
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the vimdocs casing. `<Leader>` must be capitalized.
    mappings = {
      -- ════════════════════════════════════════════════════════════════
      -- VS Code-style chord bindings
      --
      -- ⚠️  Ctrl+Shift+<key> bindings (C-S-p, C-S-f, C-S-e) only reach Neovim
      --     if your TERMINAL forwards them via the kitty keyboard protocol.
      --     Works in: Kitty, WezTerm, Ghostty, Alacritty (with config), Neovim ≥ 0.10.
      --     If a Ctrl+Shift map seems dead, your terminal is swallowing it —
      --     the plain Ctrl maps (C-p, C-s) work everywhere.
      -- ════════════════════════════════════════════════════════════════
      n = {
        -- VS Code: Ctrl+P → quick open / find files
        ["<C-p>"] = { function() require("snacks").picker.files() end, desc = "Find files" },
        -- VS Code: Ctrl+Shift+P → command palette
        ["<C-S-p>"] = { function() require("snacks").picker.commands() end, desc = "Command palette" },
        -- VS Code: Ctrl+Shift+F → search across project
        ["<C-S-f>"] = { function() require("snacks").picker.grep() end, desc = "Project search (grep)" },
        -- VS Code: Ctrl+Shift+E → toggle file explorer
        ["<C-S-e>"] = { "<Cmd>Neotree toggle<CR>", desc = "Toggle file tree" },
        -- VS Code: Ctrl+S → save
        ["<C-s>"] = { "<Cmd>w<CR>", desc = "Save file" },
        -- VS Code: Ctrl+` → toggle a horizontal (bottom) terminal.
        -- If your terminal doesn't forward Ctrl+backtick, swap this for "<C-S-j>".
        ["<C-`>"] = { "<Cmd>ToggleTerm direction=horizontal<CR>", desc = "Toggle horizontal terminal" },

        -- ── Existing AstroNvim buffer mappings (kept) ──
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },
      },
      i = {
        -- VS Code: Ctrl+S → save without leaving insert mode
        -- (`<Cmd>` keeps you in insert mode, unlike a bare `:w`)
        ["<C-s>"] = { "<Cmd>w<CR>", desc = "Save file" },
      },
      v = {
        -- VS Code: Ctrl+S → save from visual mode too
        ["<C-s>"] = { "<Cmd>w<CR>", desc = "Save file" },
      },
      t = {
        -- Terminal mode: Ctrl+` also toggles the terminal closed from inside it
        ["<C-`>"] = { "<Cmd>ToggleTerm<CR>", desc = "Toggle terminal" },
      },
    },
    -- User commands — these appear in the command palette (Ctrl+Shift+P) and `:` completion.
    commands = {
      TerminalHorizontal = {
        function() vim.cmd "ToggleTerm direction=horizontal" end,
        desc = "Toggle horizontal terminal",
      },
    },
  },
}
