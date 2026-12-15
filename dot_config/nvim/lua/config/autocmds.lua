local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("yank_highlight", { clear = true }),
  desc = "Highlight copied text",
  callback = function()
    vim.hl.on_yank()
  end,
})

autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("restore_last_location", { clear = true }),
  desc = "Restore the last cursor position",
  callback = function(event)
    local buf = event.buf
    if vim.bo[buf].filetype == "gitcommit" or vim.b[buf].last_location_restored then
      return
    end
    vim.b[buf].last_location_restored = true

    local mark = vim.api.nvim_buf_get_mark(buf, "\"")
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(buf) then
      vim.api.nvim_win_set_cursor(0, mark)
    end
  end,
})

autocmd("FileType", {
  group = vim.api.nvim_create_augroup("close_with_q", { clear = true }),
  pattern = { "help", "qf", "checkhealth" },
  desc = "Close utility windows with q",
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", {
      buffer = event.buf,
      silent = true,
      desc = "Close window",
    })
  end,
})

autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
  pattern = {
    "lua",
    "help",
    "rust",
    "python",
    "sh",
    "bash",
    "go",
    "json",
    "jsonc",
    "json5",
    "toml",
    "yaml",
    "markdown",
    "dockerfile",
    "diff",
    "gitcommit",
    "gitrebase",
    "gitconfig",
    "gitignore",
    "gitattributes",
  },
  desc = "Enable Treesitter highlighting",
  callback = function()
    vim.treesitter.start()
  end,
})
