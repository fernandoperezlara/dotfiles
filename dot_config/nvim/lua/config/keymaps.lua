local keymap = vim.keymap.set

-- File explorer
keymap("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle file tree" })

-- Fuzzy finder
keymap("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
keymap("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Search text" })
keymap("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })

-- Git
keymap("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Open Neogit" })
keymap("n", "<leader>gl", "<cmd>LazyGit<cr>", { desc = "Open Lazygit" })

-- Diagnostics
keymap("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Toggle diagnostics" })

-- Terminal
keymap("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })
