--[[
                               ___
      ___        ___          /__/\
     /__/\      /  /\        |  |::\
     \  \:\    /  /:/        |  |:|:\
      \  \:\  /__/::\      __|__|:|\:\
  ___  \__\:\ \__\/\:\__  /__/::::| \:\
 /__/\ |  |:|    \  \:\/\ \  \:\~~\__\/
 \  \:\|  |:|     \__\::/  \  \:\
  \  \:\__|:|     /__/:/    \  \:\
   \__\::::/      \__\/      \  \:\
       ~~~~                   \__\/
--]]

-- Last Change : 2026-12-05
--  Maintainer : 樊 振剛（ハン シンゴウ）
--        Mail : fantaro@gmail.com
--      Github : https://github.com/fantaro

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Define keymap shorthand using Neovim's vim.keymap.set API
local map = vim.keymap.set

-- Function key mappings --------------------------------------
-- F2: Create new tab
map("n", "<F2>", "<cmd>tabnew<cr>", { silent = true, desc = "Create new tab" })

-- F3: Toggle spell check
map("n", "<F3>", "<cmd>setlocal spell!<cr>", { desc = "Toggle spell check" })

-- F4: Interactive search/replace
map("n", "<F4>", ":%s///gc<Left><Left><Left><Left>", { desc = "Interactive search/replace" })
map("v", "<F4>", ":s///gc<Left><Left><Left><Left>", { desc = "Interactive search/replace" })

-- F6: Reload file with different encoding
map("n", "<F6>", ":e ++enc=latin1|macroman|cp932|euc-jp|sjis|cp949|euc-kr|cp936|euc-cn|cp950|big5|euc-tw|utf-8|ucs-2|ucs-2le|utf-16|utf-16le", { desc = "Reload file with different encoding" })

-- F7: Change file format (line endings)
map("n", "<F7>", ":e ++ff=dos|unix|mac", { desc = "Change file format" })

-- F8: Toggle relative line numbers
map("n", "<F8>", "<cmd>setlocal relativenumber!<cr>", { desc = "Toggle relative line numbers" })

-- F9: Show register contents
map("n", "<F9>", "<cmd>registers<cr>", { silent = true, desc = "Show register contents" })

-- Normal key mappings --------------------------------------
-- Use Ctrl+hjkl for navigation in command mode
map("c", "<C-k>", "<Up>")
map("c", "<C-j>", "<Down>")
map("c", "<C-h>", "<Left>")
map("c", "<C-l>", "<Right>")

-- Scrolls down 5 lines
map({"n", "v", "o"}, "<Space>", "5<C-e>")

-- Scrolls up 5 lines
map({"n", "v", "o"}, "<S-Space>", "5<C-y>")

-- Execute macros with lazyredraw for better performance
map('n', '@', function()
	print("Macro start !")
    local count = vim.v.count1
    local register = vim.fn.getcharstr()
    vim.opt.lazyredraw = true
    vim.cmd("syntax off")
    -- Execute the macro, turning off auto commands (noa) for even more speed
    vim.api.nvim_command(string.format('noa norm! %d@%s', count, register))
    vim.cmd("syntax on")
    vim.opt.lazyredraw = false
	print("Macro end !")
end, { noremap = true, desc = "Faster macro execution" })

-- Auto-escape / and ? in search mode
map("c", "/", function()
	return vim.fn.getcmdtype() == "/" and "\\/" or "/"
end, { expr = true, desc = "Auto-escape / in forward search" })
map("c", "?", function()
	return vim.fn.getcmdtype() == "?" and "\\?" or "?"
end, { expr = true, desc = "Auto-escape ? in backward search" })

-- Disable dangerous quit shortcuts
map("n", "ZZ", "<NOP>")
map("n", "ZQ", "<NOP>")

-- Disable middle mouse paste
local middle_mouse_keys = {
  "<MiddleMouse>",
  "<2-MiddleMouse>",
  "<3-MiddleMouse>",
  "<4-MiddleMouse>",
}
for _, key in ipairs(middle_mouse_keys) do
  map({ "n", "v", "o", "i" }, key, "<Nop>", { desc = "Disable middle mouse paste" })
end

-- Leader key mappings -------------------------------------------
-- Select entire buffer
map("n", "<leader>a", "ggVG", { desc = "Select all" })

-- Jump to the first non-blank character of the line
map({"n", "v", "o"}, "<leader>h", "^", { desc = "To the first non-blank character of the line." })

-- Jump to the end of the line
map({"n", "v", "o"}, "<leader>l", "$", { desc = "To the end of the line." })

-- Copy to system clipboard
map("v", "<leader>y", "\"+y", { desc = "Copy to system clipboard." })

-- Paste from system clipboard
map({"n", "v", "o"}, "<leader>p", "\"+gP", { desc = "Paste from system clipboard." })
map({"i", "c"}, "<leader>p", "<C-r>+", { desc = "Paste from system clipboard." })

-- Move line down and up
map("n", "<Leader>j", ":m .+1<CR>==", { silent = true, desc = "Move line down" })
map("n", "<Leader>k", ":m .-2<CR>==", { silent = true, desc = "Move line up" })
map("i", "<Leader>j", "<Esc>:m .+1<CR>==gi", { silent = true, desc = "Move line down in insert mode" })
map("i", "<Leader>k", "<Esc>:m .-2<CR>==gi", { silent = true, desc = "Move line up in insert mode" })
map("v", "<Leader>j", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("v", "<Leader>k", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })
