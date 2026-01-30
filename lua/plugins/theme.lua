return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha", -- We prep it to be Mocha
      term_colors = true,
      transparent_background = false,
      
      -- "Rice" your plugins so they match the theme
      integrations = {
        blink_cmp = true,
        gitsigns = true,
        mason = true,
        neotree = true,
        mini = {
          enabled = true,
          indentscope_color = "",
        },
        native_lsp = {
          enabled = true,
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
      },
    },
  },
  -- REMOVED: The block that forced colorscheme = "catppuccin"
}