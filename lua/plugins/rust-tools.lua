return {
  {
    "saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      completion = {
        cmp = { enabled = true }, -- Integrates with your autocomplete
      },
      popup = {
        autofocus = true,
        border = "rounded",
      },
    },
    keys = {
      { "<leader>rc", function() require("crates").show_popup() end, desc = "Show Crate Details" },
      { "<leader>ru", function() require("crates").upgrade_crate() end, desc = "Upgrade Crate" },
    },
  },
}