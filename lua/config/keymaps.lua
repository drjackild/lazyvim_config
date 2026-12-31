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

-- Toggle a persistent floating terminal in the project root
vim.keymap.set({ "n" }, "<leader>fl", function()
  Snacks.terminal.toggle(nil, {
    cwd = LazyVim.root(),
    id = "float_term",
    win = {
      position = "float",
      width = 0.85,
      height = 0.80,
      border = "rounded",
    },
  })
end, { desc = "Terminal (Float, Root Dir)" })

-- Toggle a persistent right-side terminal in the project root
vim.keymap.set({ "n" }, "<leader>fs", function()
  Snacks.terminal.toggle(nil, {
    cwd = LazyVim.root(),
    id = "side_term",
    win = {
      position = "right",
      width = 0.35,
    },
  })
end, { desc = "Terminal (Side, Root Dir)" })
