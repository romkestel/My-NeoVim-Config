return {
  {
    "vyfor/cord.nvim",
    event = "VeryLazy",
    opts = {
      usercmds = true, -- Enables commands like :CordReconnect
      
      -- The Visuals
      display = {
        theme = "catppuccin", -- The specific icon set you asked for
        image = {
          flavor = "plain", -- "plain" = Flat/Simple icons. Change to "colored" if you want original colors.
        },
      },
      
      -- The Text
      editor = {
        client = "neovim",
        tooltip = "The One True Editor",
      },
    },
  },
}