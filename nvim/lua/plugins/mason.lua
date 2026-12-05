-- Customize Mason

---@type LazySpec
return {
  -- use mason-tool-installer for automatically installing Mason packages
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- Function form so these are appended to the lists the community packs build,
    -- instead of a plain opts table replacing them.
    opts = function(_, opts)
      -- Make sure to use the names found in `:Mason`
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed or {}, {
        -- install language servers
        "lua-language-server",

        -- install formatters
        "stylua",

        -- install debuggers (used by neotest's "debug test" and nvim-dap)
        "debugpy", -- Python
        "delve", -- Go
        "js-debug-adapter", -- JS / TS (vitest, jest, node)

        -- install any other package
        "tree-sitter-cli",
      })
    end,
  },
}
