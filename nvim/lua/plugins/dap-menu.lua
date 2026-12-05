-- Right-click (PopUp menu) "Toggle Breakpoint" for nvim-dap.
--
-- Shown in source files of the languages that have a debugger set up:
-- JS/TS (js-debug-adapter), Go (delve), Python (debugpy), C/C++/Rust (codelldb).
-- With the default `mousemodel=popup_setpos` the cursor moves to the clicked
-- line first, so the breakpoint lands on the line you right-clicked.
-- Keyboard equivalent: <Leader>db / F9.

local debuggable = {
  javascript = true,
  javascriptreact = true,
  typescript = true,
  typescriptreact = true,
  go = true,
  python = true,
  c = true,
  cpp = true,
  rust = true,
}

local label = [[Toggle\ Breakpoint]]

local function remove_menu()
  pcall(vim.cmd, [[aunmenu PopUp.-DapSep-]])
  pcall(vim.cmd, "aunmenu PopUp." .. label)
end

---@type LazySpec
return {
  "mfussenegger/nvim-dap",
  -- `init` runs at startup; clicking the entry calls require("dap"), which
  -- loads nvim-dap on demand.
  init = function()
    vim.api.nvim_create_autocmd("MenuPopup", {
      group = vim.api.nvim_create_augroup("dap_popup_menu", { clear = true }),
      callback = function(args)
        remove_menu()
        if vim.bo[args.buf].buftype == "" and debuggable[vim.bo[args.buf].filetype] then
          vim.cmd [[anoremenu PopUp.-DapSep- <Nop>]]
          vim.cmd("anoremenu PopUp." .. label .. [[ <Cmd>lua require("dap").toggle_breakpoint()<CR>]])
        end
      end,
    })
  end,
}
