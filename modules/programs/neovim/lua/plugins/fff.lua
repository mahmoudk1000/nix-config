require("lze").load({
	{
		"fff.nvim",
		lazy = false,
		after = function()
			require("fff").setup({
				hl = {
					border = 'FloatBorder',
					normal = 'NormalFloat',
					cursor = 'CursorLine',
					matched = 'IncSearch',
					title = 'FloatTitle',
					prompt = 'Question',
					active_file = 'Visual',
					frecency = 'Number',
					debug = 'Comment',
				},
			})
		end,
	},
})
