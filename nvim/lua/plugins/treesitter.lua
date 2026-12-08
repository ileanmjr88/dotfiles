-- Customize Treesitter
-- --------------------
-- Treesitter customizations are handled with AstroCore
-- as nvim-treesitter simply provides a download utility for parsers

---@type LazySpec
return {
  "AstroNvim/astrocore",
  -- Function form so these are appended to the lists the community packs build,
  -- instead of a plain opts table replacing them.
  ---@param opts AstroCoreOpts
  opts = function(_, opts)
    opts.treesitter = opts.treesitter or {}
    opts.treesitter.ensure_installed = require("astrocore").list_insert_unique(opts.treesitter.ensure_installed or {}, {
      "lua",
      "vim",
      -- neotest-vitest / neotest-jest find tests by parsing the file with
      -- these; without them no tests are discovered in *.test.ts(x) files.
      "javascript",
      "typescript",
      "tsx",
    })
  end,
}
