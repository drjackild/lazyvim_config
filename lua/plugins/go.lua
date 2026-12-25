return {
  -- LSP / Gopls Configuration
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gopls = {
          settings = {
            gopls = {
              analyses = {
                unusedparams = true,
                shadow = true,
                nilness = true,
                unusedwrite = true,
                useany = true,
              },
              staticcheck = true,
              usePlaceholders = true,
              completeUnimported = true,
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
            },
          },
        },
      },
    },
  },

  -- Disable CLI linter in nvim-lint so gopls handles diagnostics
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        go = {},
      },
    },
  },

  -- Gopher plugin helpers (Tags, IfErr, Comments)
  {
    "olexsmir/gopher.nvim",
    ft = "go",
    build = function()
      vim.cmd.GoInstallDeps()
    end,
    opts = {},
    keys = {
      {
        "<leader>cgi",
        function()
          -- Prompts for receiver and interface, e.g.: s *Service io.Reader
          vim.ui.input({ prompt = "GoImpl (e.g. s *Service io.Reader): " }, function(input)
            if input and #input > 0 then
              vim.cmd("GoImpl " .. input)
            end
          end)
        end,
        desc = "Implement Interface (Interactive)",
      },
      { "<leader>cgs", "<cmd>GoTagAdd json<cr>", desc = "Add JSON Struct Tags" },
      { "<leader>cgy", "<cmd>GoTagAdd yaml<cr>", desc = "Add YAML Struct Tags" },
      { "<leader>cgr", "<cmd>GoTagRm json<cr>", desc = "Remove JSON Struct Tags" },
      { "<leader>cge", "<cmd>GoIfErr<cr>", desc = "Generate 'if err != nil'" },
      { "<leader>cgc", "<cmd>GoCmt<cr>", desc = "Generate Doc Comment" },
    },
  },
}
