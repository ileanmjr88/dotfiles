-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here.

-- ── Markdown preview UX ────────────────────────────────────────────────
-- The plugin (markdown-preview.nvim) is imported in lua/community.lua.
-- Here we add the two ways to trigger it:
--   1. <Leader>mp  — buffer-local keymap, only on markdown files
--   2. Right-click → "Markdown Preview" — popup menu entry, only while in a .md file
local md_grp = vim.api.nvim_create_augroup("md_preview_ux", { clear = true })

-- Buffer-local keymap on every markdown buffer.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  group = md_grp,
  callback = function(args)
    vim.keymap.set(
      "n",
      "<Leader>mp",
      "<Cmd>MarkdownPreviewToggle<CR>",
      { buffer = args.buf, desc = "Markdown preview (toggle)" }
    )
  end,
})

-- Add the right-click entry when entering a markdown file, remove it on leave
-- so it doesn't clutter the popup menu in other filetypes.
vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*.md",
  group = md_grp,
  callback = function() vim.cmd [[anoremenu PopUp.Markdown\ Preview <Cmd>MarkdownPreviewToggle<CR>]] end,
})
vim.api.nvim_create_autocmd("BufLeave", {
  pattern = "*.md",
  group = md_grp,
  callback = function() pcall(vim.cmd, [[aunmenu PopUp.Markdown\ Preview]]) end,
})
