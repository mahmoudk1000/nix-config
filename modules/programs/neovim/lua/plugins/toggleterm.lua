require("lze").load({
	{
		"toggleterm.nvim",
		cmd = { "ToggleTerm", "TermExec" },
		after = function()
			require("toggleterm").setup({
				size = function(term)
					if term.direction == "horizontal" then
						return math.floor(vim.o.lines * 0.3)
					elseif term.direction == "vertical" then
						return math.floor(vim.o.columns * 0.3)
					end
				end,
				shade_terminals = false,
				highlights = {
					Normal = { link = "NormalFloat" },
					NormalFloat = { link = "NormalFloat" },
					FloatBorder = { link = "FloatBorder" },
				},
				float_opts = {
					border = "rounded",
				},
			})
		end,
	},
})
