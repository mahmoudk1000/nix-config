require("lze").load({
	{
		"oil.nvim",
		lazy = false,
		after = function()
			require("oil").setup({
				default_file_explorer = true,
				skip_confirm_for_simple_edits = true,
				view_options = {
					show_hidden = true,
				},
				columns = {
					"icon",
				},
				float = {
					padding = 3,
					max_width = 0.50,
					max_height = 0.40,
					border = "rounded",
					win_options = {
						winblend = 0,
						winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,FloatTitle:FloatTitle",
					},
				},
				confirmation = {
					border = "rounded",
					win_options = {
						winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,FloatTitle:FloatTitle",
					},
				},
				progress = {
					border = "rounded",
					win_options = {
						winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,FloatTitle:FloatTitle",
					},
				},
				keymaps = {
					["q"] = { "actions.close", mode = "n" },
					["<"] = { "actions.parent", mode = "n" },
					[">"] = { "actions.select", mode = "n" },
					["<C-h>"] = false,
					["<C-l>"] = false,
					["<C-s>"] = false,
					["<C-v>"] = { "actions.select", opts = { vertical = true }, desc = "Open in vertical split" },
					["<C-x>"] = { "actions.select", opts = { horizontal = true }, desc = "Open in horizontal split" },
				},
			})
		end,
	},
})
