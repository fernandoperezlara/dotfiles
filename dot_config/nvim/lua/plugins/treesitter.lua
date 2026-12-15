return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install({
      "lua",
      "vimdoc",
      "rust",
      "python",
      "bash",
      "go",
      "json",
      "json5",
      "toml",
      "yaml",
      "markdown",
      "markdown_inline",
      "dockerfile",
      "diff",
      "gitcommit",
      "git_rebase",
      "git_config",
      "gitignore",
      "gitattributes",
    })
  end,
}
