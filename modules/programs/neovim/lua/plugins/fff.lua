require("lze").load({
	{
		"fff.nvim",
		lazy = false,
		keys = {
			{
				"<leader>sf",
				function()
					require("fff").find_files()
				end,
				desc = "[S]earch [f]iles",
			},
			{
				"<leader>sg",
				function()
					require("fff").live_grep()
				end,
				desc = "[S]earch by [g]rep",
			},
			{
				"<leader>sw",
				function()
					require("fff").live_grep({ query = vim.fn.expand("<cword>") })
				end,
				desc = "[S]earch [w]ord",
			},
		},
		after = function()
			require("fff").setup({})
		end,
	},
})
