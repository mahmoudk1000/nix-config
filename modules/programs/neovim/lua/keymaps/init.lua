local map = vim.keymap.set

-- Navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move left" })
map("n", "<C-j>", "<C-w>j", { desc = "Move down" })
map("n", "<C-k>", "<C-w>k", { desc = "Move up" })
map("n", "<C-l>", "<C-w>l", { desc = "Move right" })

-- Resize
-- Resize
map("n", "<C-S-k>", ":resize +2<CR>", { desc = "Height +" })
map("n", "<C-S-j>", ":resize -2<CR>", { desc = "Height -" })
map("n", "<C-S-l>", ":vertical resize -2<CR>", { desc = "Width -" })
map("n", "<C-S-h>", ":vertical resize +2<CR>", { desc = "Width +" })

-- Scrolling
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up" })
map("n", "n", "nzzzv", { desc = "Next" })
map("n", "N", "Nzzzv", { desc = "Prev" })

-- Editing
map("v", "<", "<gv", { desc = "Indent left" })
map("v", ">", ">gv", { desc = "Indent right" })
map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection up", silent = true })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection down", silent = true })
map("n", "J", "mzJ`z", { desc = "Join lines" })
map("v", "p", '"_dP', { desc = "Paste" })
map({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete" })
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank" })
map("n", "<leader>Y", '"+Y', { desc = "Yank line" })

-- Quick actions
map("n", "<C-s>", ":w<CR>", { desc = "Save" })
map("i", "<C-s>", "<Esc>:w<CR>a", { desc = "Save" })
map("n", "<leader>q", ":q<CR>", { desc = "Quit" })
map("n", "<leader>Q", ":qa!<CR>", { desc = "Quit all" })

-- Buffers
map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Prev buffer" })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

-- Terminal
map("t", "<Esc><Esc>", "<C-><C-n>", { desc = "Exit terminal" })

-- Diagnostics
map("n", "[d", function()
	vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Prev diagnostic" })
map("n", "]d", function()
	vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- Toggles
map("n", "<leader>ts", function()
	vim.o.spell = not vim.o.spell
end, { desc = "Toggle spell" })

map("n", "<leader>tw", function()
	vim.o.wrap = not vim.o.wrap
end, { desc = "Toggle wrap" })

-- Search
map("n", "<leader>sf", function()
	require("fff").find_files()
end, { desc = "Search files" })
map("n", "<leader>/", function()
	require("fff").live_grep()
end, { desc = "Search grep" })
map("n", "<leader>sw", function()
	require("fff").live_grep({ query = vim.fn.expand("<cword>") })
end, { desc = "Search word" })

-- Terminal
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal" })
map({ "n", "t" }, "<A-t>", "<cmd>1ToggleTerm direction=horizontal<CR>", { desc = "Toggle terminal" })
map({ "n", "t" }, "<A-f>", "<cmd>2ToggleTerm direction=float<CR>", { desc = "Toggle floating terminal" })

-- Explorer
map("n", "-", function()
	require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
end, { desc = "Open parent dir" })
map("n", "<C-n>", function()
	if not require("mini.files").close() then
		require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
	end
end, { desc = "Toggle explorer" })
