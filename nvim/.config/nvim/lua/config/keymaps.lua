-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- =====================================================
-- Core: escape / cleanliness
-- =====================================================
map("i", "jk", "<Esc>", opts)
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

-- =====================================================
-- Navigation quality-of-life
-- =====================================================
map({ "n", "v" }, "H", "^", opts)
map({ "n", "v" }, "L", "$", opts)

map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)
map("n", "n", "nzzzv", opts)
map("n", "N", "Nzzzv", opts)

-- =====================================================
-- Clipboard / registers (explicit, no global clipboard override)
-- =====================================================

-- Paste over selection without overwriting your yank/clipboard
map("x", "<leader>p", [["_dP]], opts)

-- Yank to system clipboard
map({ "n", "v" }, "<leader>y", [["+y]], opts)
map("n", "<leader>Y", [["+Y]], opts)

-- Delete without overwriting registers
map({ "n", "v" }, "<leader>d", [["_d]], opts)

-- =====================================================
-- Windows
-- =====================================================
-- map("n", "<C-h>", "<C-w>h", opts)
-- map("n", "<C-j>", "<C-w>j", opts)
-- map("n", "<C-k>", "<C-w>k", opts)
-- map("n", "<C-l>", "<C-w>l", opts)

map("n", "<leader>sv", "<C-w>v", opts)
map("n", "<leader>sh", "<C-w>s", opts)
map("n", "<leader>se", "<C-w>=", opts)
map("n", "<leader>sx", "<cmd>close<CR>", opts)

map("n", "<leader>rj", "<cmd>resize -2<CR>", opts)
map("n", "<leader>rk", "<cmd>resize +2<CR>", opts)
map("n", "<leader>rh", "<cmd>vertical resize -4<CR>", opts)
map("n", "<leader>rl", "<cmd>vertical resize +4<CR>", opts)

-- =====================================================
-- Tabs
-- =====================================================
map("n", "<leader>ta", "<cmd>tabnew<CR>", opts)
map("n", "<leader>tn", "<cmd>tabnext<CR>", opts)
map("n", "<leader>tx", "<cmd>tabclose<CR>", opts)

-- =====================================================
-- Buffers
-- =====================================================
map("n", "<leader>bn", "<cmd>bnext<CR>", opts)
map("n", "<leader>bp", "<cmd>bprev<CR>", opts)
map("n", "<leader>bd", "<cmd>bdelete<CR>", opts)
map("n", "<leader>bl", "<cmd>ls<CR>", opts)

-- =====================================================
-- File actions
-- =====================================================
map("n", "<leader>w", "<cmd>write<CR>", opts)
map("n", "<leader>q", "<cmd>quit<CR>", opts)

-- =====================================================
-- Editing
-- =====================================================
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

map("x", "<leader>p", [["_dP]], opts)

--- ====================================================
--- Release tmux base prefix
--- ====================================================
vim.keymap.del("n", "<C-s>")
