-- Tabout configuration for ultimate-autopair.
--
-- The `ultimate-autopair` plugin itself is imported by the astrocommunity pack
-- (`astrocommunity.editing-support.ultimate-autopair-nvim`) in `lua/community.lua`.
-- This file ONLY overrides its `opts` to enable the "tabout" module — lazy.nvim
-- deep-merges this with the community spec, so the import stays intact.
--
-- Tabout = when your cursor sits just before a closing ) ] } " ' ` >, pressing the
-- tabout key jumps PAST it instead of inserting a character. (VS Code's Tab-out feel.)

---@type LazySpec
return {
  "altermo/ultimate-autopair.nvim",
  opts = {
    tabout = {
      enable = true,
      map = "<C-l>", -- insert-mode tabout key (reliable: no completion/Tab conflicts)
      cmap = "<C-l>", -- same, in the command line
      hopout = true, -- jump OUT of the surrounding pair, not just over one char
      do_nothing_if_fail = true, -- if there's nothing to tab out of, do nothing
    },
  },
}

-- ════════════════════════════════════════════════════════════════════════════
--  OPTIONAL: bind tabout to <Tab> with a completion-aware fall-through
--
--  Your completion engine is **blink.cmp**, so the Tab chain has to be wired
--  through blink (it owns <Tab> while the completion menu is open). The chain:
--
--      1. completion menu open?  → accept the selection
--      2. else cursor before a pair?  → tab out of it
--      3. else                   → insert a literal <Tab>
--
--  To switch from <C-l> to <Tab>, do BOTH of the following:
--
--  ── Step 1: in the `opts.tabout` table ABOVE, change ──
--        map  = "<Tab>",
--        cmap = "<Tab>",
--        do_nothing_if_fail = false,   -- so a failed tabout inserts a real <Tab>
--
--  ── Step 2: create `lua/plugins/blink.lua` with this spec (or uncomment here ──
--     by moving it into its own file — two return statements can't share a file):
--
--      ---@type LazySpec
--      return {
--        "Saghen/blink.cmp",
--        opts = {
--          keymap = {
--            ["<Tab>"] = {
--              -- 1. accept the completion item if the menu is visible
--              "select_and_accept",
--              -- 2. otherwise let it fall through to ultimate-autopair's <Tab>
--              --    map, which tabs out of a pair OR inserts a literal Tab
--              --    (because do_nothing_if_fail = false from Step 1)
--              "fallback",
--            },
--          },
--        },
--      }
--
--  Note: blink's default <Tab> handles snippet jumps; this override replaces that.
--  If you want snippet-jump preserved, insert a function before "fallback":
--      function(cmp) if cmp.snippet_active() then return cmp.snippet_forward() end end,
-- ════════════════════════════════════════════════════════════════════════════
