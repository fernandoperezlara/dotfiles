return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")
    local golangci = require("config.golangci")

    -- Use golangci-lint v2 and the same project configuration as Conform.
    lint.linters.golangcilint.args = {
      "run",
      "--output.json.path=stdout",
      "--output.text.path=",
      "--output.tab.path=",
      "--output.html.path=",
      "--output.checkstyle.path=",
      "--output.code-climate.path=",
      "--output.junit-xml.path=",
      "--output.teamcity.path=",
      "--output.sarif.path=",
      "--issues-exit-code=0",
      "--show-stats=false",
      "--path-mode=abs",
      "--config",
      function()
        return golangci.find_config(0)
      end,
      function()
        return vim.fs.dirname(vim.api.nvim_buf_get_name(0))
      end,
    }

    vim.api.nvim_create_autocmd("BufWritePost", {
      group = vim.api.nvim_create_augroup("go_lint", { clear = true }),
      desc = "Run project Go linters after saving",
      callback = function(event)
        if vim.bo[event.buf].filetype ~= "go" or not golangci.find_config(event.buf) then
          return
        end
        vim.api.nvim_buf_call(event.buf, function()
          local directory = vim.fs.dirname(vim.api.nvim_buf_get_name(event.buf))
          lint.try_lint("golangcilint", {
            cwd = vim.fs.root(directory, { "go.mod", ".git" }) or directory,
          })
        end)
      end,
    })
  end,
}
