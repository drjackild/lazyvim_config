return {
  "okuuva/auto-save.nvim",
  cmd = "ASToggle",
  event = { "InsertLeave", "TextChanged" },
  opts = {
    enabled = true,
    trigger_events = {
      immediate_save = { "FocusLost" },
      defer_save = { "InsertLeave", "TextChanged" },
      cancel_deferred_save = { "InsertEnter" },
    },
    debounce_delay = 1000,
    condition = function(buf)
      if not vim.bo[buf].modifiable then
        return false
      end

      local excluded_filetypes = { "gitcommit", "gitrebase", "oil", "neo-tree" }
      if vim.list_contains(excluded_filetypes, vim.bo[buf].filetype) then
        return false
      end

      return true
    end,
  },
  keys = {
    { "<leader>uv", "<cmd>ASToggle<CR>", desc = "Toggle Auto-Save" },
  },
}
