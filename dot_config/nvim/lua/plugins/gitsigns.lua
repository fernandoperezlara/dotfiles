return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    attach_to_untracked = true,
    current_line_blame = true,
    preview_config = {
      border = "single",
    },
  },
}
