-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Manual save with formatting (works in Normal, Insert, and Visual modes)
vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", function()
  LazyVim.format({ force = true })
  vim.cmd("write")
end, { desc = "Format and Save File" })

local ok, wk = pcall(require, "which-key")
if ok then
  wk.add({
    { "<leader>o", group = "Org" },
  })
end
