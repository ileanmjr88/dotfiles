-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.pack.lua" },
  -- import/override with your plugins folder
  { import = "astrocommunity.pack.cpp" },
  { import = "astrocommunity.pack.go" },
  { import = "astrocommunity.pack.python" },
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.editing-support.ultimate-autopair-nvim" },
  { import = "astrocommunity.editing-support.auto-save-nvim" },
  -- Live markdown preview in the browser (:MarkdownPreviewToggle).
  -- UX (keymap + right-click menu) is wired up in lua/polish.lua.
  { import = "astrocommunity.markdown-and-latex.markdown-preview-nvim" },
  -- Multi-cursor editing (VS Code Ctrl-D feel). Ctrl-n selects the word under the
  -- cursor and adds the next match; Ctrl-Up / Ctrl-Down add vertical cursors.
  { import = "astrocommunity.editing-support.vim-visual-multi" },
  -- "Problems panel" — a project-wide diagnostics list (:Trouble). Maps under <Leader>x.
  { import = "astrocommunity.diagnostics.trouble-nvim" },
  -- Test runner UI. The go / python / typescript packs auto-attach their neotest
  -- adapters (neotest-golang, neotest-python, neotest-jest) now that this core is present.
  { import = "astrocommunity.test.neotest" },
  -- Side-by-side diffs, file/repo history and 3-way merge conflicts (:DiffviewOpen).
  -- Keymaps are in lua/plugins/diffview.lua. Full git UI: lazygit on <Leader>gg.
  { import = "astrocommunity.git.diffview-nvim" },
  -- Task runner ("run configurations"): detects package.json scripts, Makefiles,
  -- go/cargo/just targets. Maps under <Leader>M.
  { import = "astrocommunity.code-runner.overseer-nvim" },
  -- HTTP client for .http files (Postman-style, same format as JetBrains / VS Code
  -- REST Client), using curl. <Leader>rr runs the request under the cursor.
  -- Example: examples/api.http. (Not kulala: its backend needs a license token.)
  { import = "astrocommunity.programming-language-support.rest-nvim" },
}
