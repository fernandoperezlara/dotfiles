return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  opts = function()
    local ruff = require("conform.util").find_executable({ ".venv/bin/ruff" }, "ruff")
    local golangci_config = require("config.golangci").find_config

    return {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_organize_imports", "ruff_format" },
        rust = { "rustfmt" },
        go = function(bufnr)
          return golangci_config(bufnr) and { "golangci-lint" } or { "gofmt" }
        end,
        sh = { "shfmt" },
        bash = { "shfmt" },
        json = { "prettier" },
        jsonc = { "prettier" },
        json5 = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        toml = { "taplo" },
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "never",
      },
      formatters = {
        ["golangci-lint"] = {
          args = function(_, ctx)
            return { "fmt", "--stdin", "--config", golangci_config(ctx.buf) }
          end,
          cwd = function(_, ctx)
            return vim.fs.root(ctx.dirname, { "go.mod", ".git" })
          end,
        },
        ruff_organize_imports = {
          command = ruff,
        },
        ruff_format = {
          command = ruff,
        },
        rustfmt = {
          options = { nightly = true },
        },
        shfmt = {
          prepend_args = { "-i", "2" },
        },
      },
    }
  end,
}
