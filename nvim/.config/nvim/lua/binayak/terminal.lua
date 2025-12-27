--
local M = {}

-- Create or toggle a single persistent terminal buffer
local term_bufnr = nil

local function open_term_split()
  -- Create buffer if it doesn't exist or got wiped
  if not (term_bufnr and vim.api.nvim_buf_is_valid(term_bufnr)) then
    vim.cmd("botright split | resize 15 | terminal")
    term_bufnr = vim.api.nvim_get_current_buf()

    -- Keep job alive when window closes; buffer remains hidden
    vim.bo[term_bufnr].bufhidden = "hide"
    vim.bo[term_bufnr].swapfile = false
  else
    -- If buffer exists, show it in a split
    vim.cmd("botright split | resize 15")
    vim.api.nvim_win_set_buf(0, term_bufnr)
  end

  vim.cmd("startinsert")
end

function M.toggle()
  -- If terminal is visible in any window, close that window
  if term_bufnr and vim.api.nvim_buf_is_valid(term_bufnr) then
    for _, win in ipairs(vim.api.nvim_list_wins()) do
      if vim.api.nvim_win_get_buf(win) == term_bufnr then
        vim.api.nvim_win_close(win, true)
        return
      end
    end
  end
  open_term_split()
end

function M.setup_keymaps()
  -- Toggle terminal
  vim.keymap.set("n", "<leader>tt", M.toggle, { desc = "Toggle terminal" })

  -- Terminal-mode escape to Normal mode
  vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal: normal mode" })

  vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]])
  vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]])
  vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]])
  vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]])
end

function M.setup_autocmds()
  vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
      -- Clean terminal buffers
      vim.opt_local.number = false
      vim.opt_local.relativenumber = false
      vim.cmd("startinsert")
    end,
  })
end

function M.setup()
  M.setup_keymaps()
  M.setup_autocmds()
end

return M
