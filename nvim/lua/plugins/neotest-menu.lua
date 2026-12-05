-- Right-click (PopUp menu) "run test" entries for neotest.
--
-- Shown only in test files, for every language that has a neotest adapter:
--   JS/TS (vitest, jest)  *.test.{js,ts,jsx,tsx,…}  *.spec.{…}
--   Python (pytest)       test_*.py  *_test.py
--   Go                    *_test.go
--   C/C++ (CTest)         *_test.cpp  *_tests.cpp  test_*.cpp  (also .cc / .cxx)
--
-- Adapters: vitest is in lua/plugins/neotest-vitest.lua; jest / python / go come
-- from the AstroCommunity language packs in lua/community.lua; C/C++ is in
-- lua/plugins/neotest-ctest.lua.

-- Lua patterns matched against the buffer's file name (basename).
local test_file_patterns = {
  "%.test%.[cm]?[jt]sx?$",
  "%.spec%.[cm]?[jt]sx?$",
  "^test_.*%.py$",
  "_test%.py$",
  "_test%.go$",
}
-- C/C++: same rule as lua/plugins/neotest-ctest.lua.
for _, ext in ipairs { "cpp", "cc", "cxx" } do
  vim.list_extend(test_file_patterns, { "_tests?%." .. ext .. "$", "^test_.*%." .. ext .. "$" })
end

-- Menu entries: { label, command }. Labels escape spaces for :menu.
local menu_items = {
  { [[Run\ Test]], [[<Cmd>lua require("neotest").run.run()<CR>]] },
  { [[Run\ All\ Tests\ in\ File]], [[<Cmd>lua require("neotest").run.run(vim.fn.expand("%"))<CR>]] },
  { [[Watch\ Tests\ in\ File]], [[<Cmd>lua require("neotest").watch.toggle(vim.fn.expand("%"))<CR>]] },
  { [[Show\ Test\ Output]], [[<Cmd>lua require("neotest").output.open({ enter = true })<CR>]] },
  { [[Toggle\ Test\ Summary]], [[<Cmd>lua require("neotest").summary.toggle()<CR>]] },
}

local function is_test_file(bufnr)
  local name = vim.fs.basename(vim.api.nvim_buf_get_name(bufnr))
  for _, pat in ipairs(test_file_patterns) do
    if name:match(pat) then return true end
  end
  return false
end

local function remove_menu()
  pcall(vim.cmd, [[aunmenu PopUp.-TestSep-]])
  for _, item in ipairs(menu_items) do
    pcall(vim.cmd, "aunmenu PopUp." .. item[1])
  end
end

local function add_menu()
  remove_menu() -- avoid duplicates
  vim.cmd [[anoremenu PopUp.-TestSep- <Nop>]]
  for _, item in ipairs(menu_items) do
    vim.cmd("anoremenu PopUp." .. item[1] .. " " .. item[2])
  end
end

---@type LazySpec
return {
  "nvim-neotest/neotest",
  -- `init` runs at startup, so the menu is ready before neotest lazy-loads;
  -- clicking an entry calls require("neotest"), which loads it on demand.
  init = function()
    -- MenuPopup fires right before the right-click menu opens. With the default
    -- `mousemodel=popup_setpos`, the cursor has already moved to where you
    -- clicked, so "Run Test" runs the test under the mouse.
    vim.api.nvim_create_autocmd("MenuPopup", {
      group = vim.api.nvim_create_augroup("neotest_popup_menu", { clear = true }),
      callback = function(args)
        if is_test_file(args.buf) then
          add_menu()
        else
          remove_menu()
        end
      end,
    })
  end,
}
