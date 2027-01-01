local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
	pattern = "*",
	group = augroup("YankHighlight", { clear = true }),
	callback = function()
		vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
	end,
	desc = "Highlight yanked text",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function(args)
		local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)

		if lang and pcall(vim.treesitter.start, args.buf, lang) then
			vim.bo[args.buf].syntax = "off"
		end
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "ansible",
	callback = function(args)
		local path = vim.api.nvim_buf_get_name(args.buf)
		if path:match("/%.github/workflows/.*%.ya?ml$") then
			vim.bo[args.buf].filetype = "yaml"
		end
	end,
})

vim.api.nvim_create_autocmd("BufReadPre", {
	group = vim.api.nvim_create_augroup("NativeBigFile", { clear = true }),
	callback = function(ev)
		local max_filesize = 1.5 * 1024 * 1024
		local ok, stats = pcall(vim.uv.fs_stat, ev.match)
		if ok and stats and stats.size > max_filesize then
			vim.b[ev.buf].bigfile = true
			vim.opt_local.swapfile = false
			vim.opt_local.foldmethod = "manual"
			vim.opt_local.undolevels = -1
			vim.opt_local.syntax = "off"
			vim.schedule(function()
				if vim.api.nvim_buf_is_valid(ev.buf) then
					pcall(vim.treesitter.stop, ev.buf)
				end
			end)
		end
	end,
})

vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("terminal", { clear = true }),
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
		vim.opt_local.foldcolumn = "0"
		vim.opt_local.statuscolumn = ""
		vim.opt_local.winbar = ""
	end,
})
