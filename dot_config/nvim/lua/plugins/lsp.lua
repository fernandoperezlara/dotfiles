return {
  "neovim/nvim-lspconfig",
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    {
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      dependencies = { "mason-org/mason.nvim" },
      opts = function()
        local tools = {
          "lua-language-server",
          "ty",
          "ruff",
          "stylua",
          "shfmt",
          "prettier",
          "taplo",
        }
        if vim.fn.executable("go") == 1 then
          vim.list_extend(tools, { "gopls", "golangci-lint" })
        end
        return { ensure_installed = tools }
      end,
    },
  },
  config = function()
    local function python_server(name)
      return function(dispatchers, config)
        local command = name
        local environments = vim.fs.find(".venv", {
          path = config.root_dir or vim.fn.getcwd(),
          upward = true,
          type = "directory",
          limit = math.huge,
        })
        for _, environment in ipairs(environments) do
          local executable = environment .. "/bin/" .. name
          if vim.fn.executable(executable) == 1 then
            command = executable
            break
          end
        end

        return vim.lsp.rpc.start({ command, "server" }, dispatchers, {
          cwd = config.root_dir,
          env = config.cmd_env,
        })
      end
    end

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = {
            library = { vim.env.VIMRUNTIME },
          },
        },
      },
    })

    vim.lsp.config("ty", {
      cmd = python_server("ty"),
    })

    vim.lsp.config("ruff", {
      cmd = python_server("ruff"),
      init_options = {
        settings = {
          configurationPreference = "filesystemFirst",
        },
      },
    })

    vim.lsp.config("rust_analyzer", {
      settings = {
        ["rust-analyzer"] = {
          check = { command = "clippy" },
          cargo = { allTargets = false },
        },
      },
    })

    vim.lsp.enable({ "lua_ls", "ty", "ruff", "gopls", "rust_analyzer" })
  end,
}
