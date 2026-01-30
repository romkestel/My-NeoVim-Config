return {
  {
    "GustavEikaas/easy-dotnet.nvim",
    dependencies = { 
      "nvim-lua/plenary.nvim", 
      "nvim-telescope/telescope.nvim", 
      "mfussenegger/nvim-dap" 
    },
    ft = { "cs", "vb", "csproj", "sln", "slnx" }, 
    config = function()
      local dotnet = require("easy-dotnet")
      local root = vim.fn.getcwd()
      -- pcall prevents the "nil path" error from crashing the config load
      pcall(function()
        dotnet.setup({
          solution_search_pattern = "*.sln*",
          root_dir = root,
          lsp = {
            enabled = true,
            roslynator_enabled = true,
            easy_dotnet_analyzer_enabled = true,
            config = {
              on_attach = function(client, bufnr)
                if client.server_capabilities.inlayHintProvider then
                   vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                end
                vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr, desc = "Hover Info" })
                vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to Definition" })
              end,
            },
          },
          test_runner = {
            viewmode = "float",
            enable_buffer_test_execution = true,
            mappings = {
              run_test_from_buffer = { lhs = "<leader>r", desc = "Run Test" },
              debug_test = { lhs = "<leader>d", desc = "Debug Test" },
              run_all = { lhs = "<leader>R", desc = "Run All Tests" },
            },
          },
          terminal = function(path, action_args)
            local commands = {
              run = function() return "dotnet run --project '" .. path .. "' " .. action_args.arguments end,
              test = function() return "dotnet test '" .. path .. "' " .. action_args.arguments end,
              restore = function() return "dotnet restore '" .. path .. "' " .. action_args.arguments end,
              build = function() return "dotnet build '" .. path .. "' " .. action_args.arguments end,
            }
            local command = commands[action_args.command]()
            vim.cmd("vsplit | term " .. command)
          end,
        })
      end)
    end, -- This comma was likely missing or misplaced
    keys = {
      { "<leader>cp", function() require("easy-dotnet").project_view() end, desc = "Select Project" },
      { "<leader>cn", function() require("easy-dotnet").new() end, desc = "New Project/Item" },
      { "<leader>cb", function() require("easy-dotnet").build_quickfix() end, desc = "Build Solution" },
      { "<leader>cr", function() require("easy-dotnet").run() end, desc = "Run Project" },
      { "<leader>ct", function() require("easy-dotnet").testrunner() end, desc = "Open Test Runner" },
      { "<leader>cs", function() require("easy-dotnet").solution_select() end, desc = "Select Solution" },
    },
  },
}