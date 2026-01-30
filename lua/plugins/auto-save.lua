return {
  {
    "okuuva/auto-save.nvim",
    version = "^1.0.0",
    cmd = "ASToggle",
    event = { "InsertLeave", "TextChanged" },
    opts = {
      enabled = true,
      
      -- 1. TRIGGER EVENTS
      trigger_events = { 
        immediate_save = { "BufLeave", "FocusLost" }, 
        defer_save = { "InsertLeave", "TextChanged" }, 
      },

      -- 2. THE DELAY
      debounce_delay = 1000, 
      
      -- 3. VISUAL FEEDBACK (The New Way)
      -- We use the 'callbacks' table to trigger a notification manually
      callbacks = {
        after_saving = function()
          -- This runs every time a save happens
          local time = vim.fn.strftime("%H:%M:%S")
          vim.notify("AutoSaved at " .. time, vim.log.levels.INFO, { title = "AutoSave" })
        end,
      },
    },
  },
}