-- Neo-tree (file explorer) overrides.
-- Goal: show dotfiles (.gitignore, .editorconfig, .env, …) in the tree,
-- but never show the noisy .git directory itself.
--
-- AstroNvim's default only sets `hide_gitignored`, so the keys below
-- deep-merge in cleanly without clobbering anything.

---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        hide_dotfiles = false, -- show files/dirs that start with a dot
        -- hide_gitignored stays true (AstroNvim default) so build artifacts /
        -- node_modules listed in .gitignore stay out of the tree. Flip to
        -- false here if you ever want to see gitignored files too.
        never_show = {
          ".git", -- the one dotfile we always want hidden
        },
      },
    },
  },
}
