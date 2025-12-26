local opt = vim.opt

-- =====================================================
-- Leader keys (must be set before keymaps)
-- =====================================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "


-- =====================================================
-- File safety & persistence
-- =====================================================
opt.swapfile = false        -- no .swp files
opt.backup = false          -- no file~
opt.undofile = true         -- persistent undo
opt.undodir = (os.getenv("HOME") or "") .. "/.nvim/undodir"

-- =====================================================
-- UI / display
-- =====================================================
opt.number = true           -- absolute line numbers
opt.relativenumber = true   -- relative line numbers
opt.cursorline = true       -- highlight current line
opt.signcolumn = "yes"      -- always show sign column
opt.termguicolors = true    -- true color support
opt.wrap = false            -- no line wrapping
-- opt.colorcolumn = "80"      -- visual guide at column 80
opt.scrolloff = 8           -- context lines above/below cursor

-- =====================================================
-- Editing & indentation
-- =====================================================
opt.expandtab = true        -- spaces instead of tabs
opt.tabstop = 2             -- visual width of a tab
opt.shiftwidth = 2          -- indentation width
opt.smartindent = true      -- basic smart indenting

-- =====================================================
-- Search behavior
-- =====================================================
opt.ignorecase = true       -- case-insensitive search
opt.smartcase = true        -- unless uppercase used
opt.incsearch = true        -- incremental search
opt.hlsearch = false        -- no persistent highlights

-- =====================================================
-- Window management
-- =====================================================
opt.splitright = true       -- vertical splits to the right
opt.splitbelow = true       -- horizontal splits below

-- =====================================================
-- Input / responsiveness
-- =====================================================
opt.mouse = "a"             -- enable mouse (all modes)
-- opt.updatetime = 50         -- faster CursorHold / diagnostics
-- opt.timeoutlen = 400        -- mapped sequence timeout (ms)
