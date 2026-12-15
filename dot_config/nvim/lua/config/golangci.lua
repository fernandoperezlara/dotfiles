local M = {}

function M.find_config(bufnr)
  local directory = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
  local names = {
    ".golangci.yml",
    ".golangci.yaml",
    ".golangci.toml",
    ".golangci.json",
    ".config/.golangci.yml",
    ".config/.golangci.yaml",
    ".config/.golangci.toml",
    ".config/.golangci.json",
  }
  local root = vim.fs.root(directory, names)
  if root then
    for _, name in ipairs(names) do
      local path = root .. "/" .. name
      if vim.fn.filereadable(path) == 1 then
        return path
      end
    end
  end
end

return M
