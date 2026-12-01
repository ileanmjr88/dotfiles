return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  config = true,
  -- Register the commands as lazy-load stubs so they show up in the command
  -- palette / `:` completion before the plugin has been triggered for the first
  -- time. Invoking any of them still lazy-loads the plugin on demand.
  cmd = {
    "ClaudeCode",
    "ClaudeCodeFocus",
    "ClaudeCodeSend",
    "ClaudeCodeStart",
    "ClaudeCodeStop",
    "ClaudeCodeStatus",
    "ClaudeCodeAdd",
    "ClaudeCodeSelectModel",
    "ClaudeCodeDiffAccept",
    "ClaudeCodeDiffDeny",
  },
  keys = {
    -- VS Code-style: Ctrl+Shift+K toggles Claude Code.
    -- (Free chord — avoids the select-all / copy muscle memory of C-S-a / C-S-c.)
    { "<C-S-k>", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    -- Same chord in visual mode sends the current selection to Claude.
    { "<C-S-k>", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude" },
  },
}

