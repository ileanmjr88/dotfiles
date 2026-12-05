-- Keymaps for diffview.nvim (imported in lua/community.lua), under the <Leader>g git group.
--   <Leader>gv  open: all uncommitted changes vs HEAD, and merge conflicts during a merge/rebase
--   <Leader>gV  close the diffview tab
--   <Leader>gh  history of the current file
--   <Leader>gH  history of the whole repo

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    mappings = {
      n = {
        ["<Leader>gv"] = { "<Cmd>DiffviewOpen<CR>", desc = "Diffview open (changes / conflicts)" },
        ["<Leader>gV"] = { "<Cmd>DiffviewClose<CR>", desc = "Diffview close" },
        ["<Leader>gh"] = { "<Cmd>DiffviewFileHistory %<CR>", desc = "File history" },
        ["<Leader>gH"] = { "<Cmd>DiffviewFileHistory<CR>", desc = "Repo history" },
      },
    },
  },
}
