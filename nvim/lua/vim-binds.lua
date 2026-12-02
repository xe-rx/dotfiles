vim.g.mapleader = " "

local map = vim.keymap.set

-- Escape
map("i", "jk", "<Esc>", { silent = true, desc = "Escape" })

-- Copy to clipboard
map({ "n", "v" }, "<leader>y", '"+y', { silent = true, desc = "Yank to clipboard" })
map("n", "<leader>yy", '"+yy', { silent = true, desc = "Yank line to clipboard" })
map("n", "<leader>Y", '"+yg_', { silent = true, desc = "Yank to clipboard (to EOL)" })

-- Paste from clipboard
map({ "n", "v" }, "<leader>p", '"+p', { silent = true, desc = "Paste from clipboard" })
map({ "n", "v" }, "<leader>P", '"+P', { silent = true, desc = "Paste before from clipboard" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })

-- Move selected lines up/down (and reindent)
map("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })

-- Split navigation
map("n", "<C-h>", "<C-w>h", { silent = true, desc = "Move to left split" })
map("n", "<C-l>", "<C-w>l", { silent = true, desc = "Move to right split" })
map("n", "<C-j>", "<C-w>j", { silent = true, desc = "Move to below split" })
map("n", "<C-k>", "<C-w>k", { silent = true, desc = "Move to above split" })
