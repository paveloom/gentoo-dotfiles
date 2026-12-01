local map = require("config.mappings").map

-- Set the leader key
vim.g.mapleader = " "

-- Move cursor up or down by display lines
map("i", "<Down>", "<C-o>gj")
map("i", "<Up>", "<C-o>gk")
map({ "n", "v" }, "<Down>", "gj")
map({ "n", "v" }, "<Up>", "gk")

-- Jump by 5 lines with <C-Up> and <C-Down>
map("i", "<C-Down>", "<C-o>5gj")
map("i", "<C-Up>", "<C-o>5gk")
map({ "n", "v" }, "<C-Down>", "5gj")
map({ "n", "v" }, "<C-Up>", "5gk")

-- Delete previous words with <C-BS>
map({ "c", "i" }, "<C-BS>", "<C-w>")

-- Insert from the system clipboard with <C-v>
map("i", "<C-v>", "<C-r><C-p>+")

-- Write the current buffer with <C-s>
map("n", "<C-s>", "<cmd>write<cr>")

-- Close the current buffer with <C-q>
map("n", "<C-q>", "<cmd>quit<cr>")

-- Search for the word under the cursor with <C-f>
map("n", "<C-f>", "*")

-- Shift lines by one indent level always
map("n", ">", ">>")
map("n", "<", "<<")
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Navigate to the alternate file with `<C-p>`
map("n", "<C-p>", "<C-^>")

-- Change and delete into the black hole register
map({ "n", "x" }, "c", "\"_c")
map("n", "C", "\"_C")
map({ "n", "x" }, "d", "\"_d")
map("n", "D", "\"_D")
map({ "n", "x" }, "s", "\"_s")

-- Don't copy the replaced text when pasting in the Visual mode
map("x", "p", "P")

-- For `<C-w>]` and `<C-w><C-]>`, split vertically first, then horizontally
map("n", "<C-w><C-]>", function()
  local win_width = vim.api.nvim_win_get_width(0)
  if win_width > vim.o.columns / 2 then
    vim.cmd("vertical wincmd ]")
  else
    vim.cmd("horizontal wincmd ]")
  end
end)
map("n", "<C-w>]", "<C-w><C-]>", { remap = true })

-- Break the undo block after every space
map("i", "<space>", "<C-g>u<space>")

-- Unbind <C-LeftMouse> which does the same as `<C-]` by default
map("n", "<C-LeftMouse>", "<nop>")

-- Switch between modes of viewing diagnostics with <A-v>
map("n", "<A-v>", function()
  local config = vim.diagnostic.config() or {}

  if config.virtual_text then
    vim.diagnostic.config({ virtual_lines = true, virtual_text = false })
    return
  end

  if config.virtual_lines then
    vim.diagnostic.config({ virtual_lines = false, virtual_text = false })
    return
  end

  vim.diagnostic.config({ virtual_lines = false, virtual_text = true })
end)

-- Toggle line wrapping
map("n", "<A-w>", function()
  vim.o.wrap = not vim.o.wrap
end)
