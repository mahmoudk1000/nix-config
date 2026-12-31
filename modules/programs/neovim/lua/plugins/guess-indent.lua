require("lze").load({
	{
		"guess-indent.nvim",
		event = { "BufReadPre", "BufNewFile" },
		after = function()
			require("guess-indent").setup({})
		end,
	},
})
