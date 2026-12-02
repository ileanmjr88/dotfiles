-- Vitest support for neotest.
--
-- neotest itself comes from `astrocommunity.test.neotest` (lua/community.lua),
-- which also provides the <Leader>T… keymaps (Tt run nearest, Tf run file, …).
-- The right-click "Run Test" menu lives in lua/plugins/neotest-menu.lua.

---@type LazySpec
return {
  "nvim-neotest/neotest",
  dependencies = { "marilari88/neotest-vitest" },
  opts = function(_, opts)
    opts.adapters = opts.adapters or {}
    -- Insert first so vitest gets priority over neotest-jest (from the
    -- typescript pack) for *.test.ts files. Each adapter checks package.json
    -- for its own dependency, so jest projects still go to neotest-jest.
    table.insert(
      opts.adapters,
      1,
      require "neotest-vitest" {
        -- Don't scan node_modules for tests (big speedup in monorepos).
        filter_dir = function(name) return name ~= "node_modules" end,
      }
    )
  end,
}
