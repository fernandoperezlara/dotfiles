return {
  "saghen/blink.cmp",
  branch = "main",
  dependencies = { "saghen/blink.lib" },
  build = function()
    require("blink.cmp").build():pwait()
  end,
  opts = {
    sources = {
      default = { "lsp", "path", "buffer" },
    },
  },
}
