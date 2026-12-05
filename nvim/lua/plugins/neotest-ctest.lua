-- C/C++ support for neotest via CTest (GoogleTest, Catch2, doctest, CppUTest).
--
-- Works in CMake projects whose tests are registered with CTest, e.g. via
-- gtest_discover_tests() / catch_discover_tests(). The adapter does NOT compile:
-- build first (cmake-tools from the cpp pack: :CMakeBuild), then run tests with
-- the usual <Leader>T… keys. Debugging (<Leader>Td) launches the test binary
-- under codelldb.
--
-- Plain-Makefile projects have no CTest: run `make test` via overseer (<Leader>Mr).

-- Test file names recognised (extensions cpp/cc/cxx):
--   foo_test.cpp  foo_tests.cpp  test_foo.cpp
local function is_test_file(file_path)
  local name, ext = vim.fs.basename(file_path):match "^(.+)%.([^.]+)$"
  if not (ext == "cpp" or ext == "cc" or ext == "cxx") then return false end
  return name:match "_tests?$" ~= nil or name:match "^test_" ~= nil
end

---@type LazySpec
return {
  "nvim-neotest/neotest",
  dependencies = { "orjangj/neotest-ctest" },
  opts = function(_, opts)
    opts.adapters = opts.adapters or {}
    table.insert(
      opts.adapters,
      require("neotest-ctest").setup {
        is_test_file = is_test_file,
        dap_adapter = "codelldb", -- registered by mason-nvim-dap (cpp pack)
      }
    )
  end,
}
