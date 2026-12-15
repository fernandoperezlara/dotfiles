local opt = vim.opt

-- Appearance
opt.cursorline = true
opt.list = true
opt.number = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.pumheight = 10
opt.winminwidth = 5
opt.laststatus = 3
opt.showmode = false
opt.fillchars = { eob = " ", diff = "╱", msgsep = "‾" }

-- Windows
opt.splitright = true
opt.splitbelow = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = -1
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Editing
opt.confirm = true
opt.modeline = false
opt.undofile = true
opt.completeopt = { "menuone", "noselect" }
opt.clipboard = "unnamedplus"
opt.mouse = "a"

-- Timing
opt.updatetime = 250
opt.timeoutlen = 500
