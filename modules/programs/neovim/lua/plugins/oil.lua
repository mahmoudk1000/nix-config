require("lze").load({
	{
		"oil.nvim",
		lazy = false,
		after = function()
			require("oil").setup({
				default_file_explorer = true,
				skip_confirm_for_simple_edits = true,
				view_options = { 
					show_hidden = true
				},
				columns = {
					"icon",
					-- "permissions",
					-- "size",
					-- "mtime",
				},
				float = {
					padding = 3,
					max_width = 0.6,
					max_height = 0.25,
				},
				keymaps = {
					["q"] = { "actions.close", mode = "n" },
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
