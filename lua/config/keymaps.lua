local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

map("n", "n", "nzzzv", { desc = "Next match (centred)" })
map("n", "N", "Nzzzv", { desc = "Prev match (centred)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centred)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centred)" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

map("x", "<leader>p", [["_dP]], { desc = "Paste (keep register)" })

map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })

map("n", "<leader><leader>", "<C-^>", { desc = "Alternate file" })

map({ "n", "i", "v" }, "<C-s>", "<cmd>write<CR><Esc>", { desc = "Save file" })

map("n", "<leader>wv", "<C-w>v", { desc = "Split right" })
map("n", "<leader>ws", "<C-w>s", { desc = "Split below" })
map("n", "<leader>wd", "<cmd>close<CR>", { desc = "Close window" })
map("n", "<leader>wo", "<cmd>only<CR>", { desc = "Close other windows" })
map("n", "<leader>w=", "<C-w>=", { desc = "Balance windows" })
map("n", "<M-h>", "<cmd>vertical resize -3<CR>", { desc = "Width -" })
map("n", "<M-l>", "<cmd>vertical resize +3<CR>", { desc = "Width +" })
map("n", "<M-j>", "<cmd>resize -3<CR>", { desc = "Height -" })
map("n", "<M-k>", "<cmd>resize +3<CR>", { desc = "Height +" })

map("n", "]b", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "[b", "<cmd>bprevious<CR>", { desc = "Previous buffer" })

map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

local term_state = { win = nil, buf = nil }
local function toggle_terminal()
	if term_state.win and vim.api.nvim_win_is_valid(term_state.win) then
		vim.api.nvim_win_hide(term_state.win)
		term_state.win = nil
		return
	end
	vim.cmd("botright 15split")
	term_state.win = vim.api.nvim_get_current_win()
	if term_state.buf and vim.api.nvim_buf_is_valid(term_state.buf) then
		vim.api.nvim_win_set_buf(term_state.win, term_state.buf)
	else
		vim.cmd("terminal")
		term_state.buf = vim.api.nvim_get_current_buf()
	end
	vim.cmd("startinsert")
end
map("n", "<leader>tt", toggle_terminal, { desc = "Toggle terminal" })
