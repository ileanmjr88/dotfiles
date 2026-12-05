-- Give <Leader>M fully to overseer (imported in lua/community.lua).
--
-- The markdown-preview community module also maps <Leader>Mp / Ms / Mt, and its
-- Mt overrode overseer's "Toggle Overseer". Markdown preview already has
-- <Leader>mp (markdown buffers only) and a right-click entry, set up in
-- lua/polish.lua, so its <Leader>M maps are removed here.

---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    local maps = opts.mappings
    maps.n["<Leader>Mp"] = false
    maps.n["<Leader>Ms"] = false
    maps.n["<Leader>M"] = { desc = require("astroui").get_icon("Overseer", 1, true) .. "Overseer" }
    maps.n["<Leader>Mt"] = { "<Cmd>OverseerToggle<CR>", desc = "Toggle Overseer" }
  end,
}
