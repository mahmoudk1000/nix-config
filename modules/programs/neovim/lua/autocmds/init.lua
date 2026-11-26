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
