return {
  "nvim-neotest/neotest",
  dependencies = {
    "nvim-neotest/nvim-nio",
    "nvim-lua/plenary.nvim",
    "antoinemadec/FixCursorHold.nvim",
    "nvim-treesitter/nvim-treesitter",
    "marilari88/neotest-vitest",
    "nvim-neotest/neotest-python",
    "nvim-neotest/neotest-jest",
    "fredrikaverpil/neotest-golang",
    "thenbe/neotest-playwright",
  },
  opts = {},
  keys = {
    { "<leader>tr", "<cmd>Neotest run<cr>" },
    { "<leader>ti", "<cmd>Neotest output<cr>" },
    { "<leader>ts", "<cmd>Neotest summary<cr>" },
  },
  config = function()
    require("neotest").setup({
      adapters = {
        require("neotest-vitest"),
        require("neotest-python"),
        require("neotest-jest"),
        require("neotest-golang"),
        require("neotest-playwright").adapter({
          options = {
            persist_project_selection = true,
            enable_dynamic_test_discovery = true,
          },
        }),
      },
    })
  end,
}
