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

map("n", "<leader>w", "<cmd>write<CR>", { desc = "Write file" })
