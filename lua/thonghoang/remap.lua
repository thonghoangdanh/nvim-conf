-- define common options
local opts = {
	noremap = true,
	silent = true,
}

vim.g.mapleader = " "

-- Better scroll
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)
vim.keymap.set("n", "<C-u>", "<C-u>zz", opts)

-- Split
vim.keymap.set("n", "<leader>/", ":vnew<CR>", { silent = true, desc = "Split vertical" })
vim.keymap.set("n", "<leader>-", ":new<CR>", { silent = true, desc = "Split horizontal" })

-- Better window navigation4
vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

-- NvimTree
vim.keymap.set("n", "<leader>e", ":Explore<CR>", { desc = "Toggle tree" })

-- Verbosely close all buffers
vim.keymap.set("n", "<leader>s", vim.cmd.w, opts)
vim.keymap.set("n", "<leader>q", "<cmd>%bd!<CR>", opts)

-- Resize window
vim.keymap.set("n", "=", [[<cmd>vertical resize +5<cr>]]) -- make the window biger vertically
vim.keymap.set("n", "-", [[<cmd>vertical resize -5<cr>]]) -- make the window smaller vertically
vim.keymap.set("n", "+", [[<cmd>horizontal resize +2<cr>]]) -- make the window bigger horizontally by pressing shift and =
vim.keymap.set("n", "_", [[<cmd>horizontal resize -2<cr>]]) -- make the window smaller horizontally by pressing shift and -

-- Exit terminal mode
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", opts)

-- Move lines
vim.keymap.set("v", "<C-j>", ":m '>+1<CR><Esc>gv", { desc = "Move selected lines down" })
vim.keymap.set("v", "<C-k>", ":m '<-2<CR><Esc>gv", { desc = "Move selected lines up" })
