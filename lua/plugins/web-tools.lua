return {
  -- 1. Live Server (Browser Auto-Refresh)
  {
    "barrett-ruth/live-server.nvim",
    build = "npm install -g live-server",
    cmd = { "LiveServerStart", "LiveServerStop" },
    keys = {
      { "<leader>wS", "<cmd>LiveServerStart<cr>", desc = "Start Live Server" },
      { "<leader>ws", "<cmd>LiveServerStop<cr>", desc = "Stop Live Server" },
    },
  },

  -- 2. Kulala.nvim (The Bulletproof HTTP Client)
  -- This replaces rest.nvim. It reads the exact same .http files.
  {
    "mistweaverco/kulala.nvim",
    ft = "http",
    keys = {
      { "<leader>Rr", function() require("kulala").run() end, desc = "Send Request" },
      { "<leader>Rl", function() require("kulala").replay() end, desc = "Replay Last" },
      { "<leader>Rt", function() require("kulala").toggle_view() end, desc = "Toggle Headers/Body" },
      { "<leader>Rn", function() require("kulala").jump_next() end, desc = "Next Request" },
      { "<leader>Rp", function() require("kulala").jump_prev() end, desc = "Prev Request" },
    },
    opts = {
      -- Use the "Split" view by default (Like Postman)
      default_view = "body", 
      debug = false,
    },
  },

  -- 3. Package.json Tools
  {
    "vuki656/package-info.nvim",
    event = "BufRead package.json",
    config = function() require("package-info").setup() end,
  },
  
  -- 4. Colorizer
  {
    "NvChad/nvim-colorizer.lua",
    opts = { user_default_options = { css = true, tailwind = true, html = true } },
  },
}