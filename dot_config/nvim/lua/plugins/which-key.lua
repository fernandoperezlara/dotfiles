return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      { "<leader>f", group = "Find" },
      { "<leader>g", group = "Git" },
      { "<leader>x", group = "Diagnostics" },
      { "<leader>t", group = "Terminal" },
    },
  },
}
