-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.list = true

vim.opt.listchars = {
  -- 1. SPACES: The subtle dots you want
  space = "·",
  
  -- 2. TABS: The Fix! (Default is ">-")
  -- We change it to an arrow + space so it doesn't look like a line
  tab = "→ ", 
  
  -- 3. OTHER: Keep these clean
  trail = "·",
  extends = "…",
  precedes = "…",
  nbsp = "␣",
}