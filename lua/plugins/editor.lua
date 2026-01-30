return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          visible = false, -- Make them actually invisible
          hide_dotfiles = false,
          hide_gitignored = false,
          hide_by_name = {
            "bin",
            "obj",
            ".git",
            ".vs",
            ".idea",
            ".vscode",
          },
        },
      },
    },
  },
}