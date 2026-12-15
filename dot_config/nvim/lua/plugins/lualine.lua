local function diff_source()
  local status = vim.b.gitsigns_status_dict
  if status then
    return {
      added = status.added,
      modified = status.changed,
      removed = status.removed,
    }
  end
end

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
      globalstatus = true,
    },
    sections = {
      lualine_b = {
        "branch",
        { "diff", source = diff_source },
      },
      lualine_c = {
        { "filename", path = 1 },
      },
    },
    extensions = { "neo-tree", "lazy" },
  },
}
