require("lze").load({
	{
		"mini.files",
		lazy = false,
		after = function()
			local MiniFiles = require("mini.files")

			MiniFiles.setup({
				mappings = {
					close = "q",
					go_in = ">",
					go_in_plus = "L",
					go_out = "<",
					go_out_plus = "H",
					trim_left = "",
					trim_right = "",
					reset = "<BS>",
					reveal_cwd = "@",
					show_help = "g?",
					synchronize = "=",
				},
			})

			local map_split = function(buf_id, lhs, direction)
				local rhs = function()
					local cur_target = MiniFiles.get_explorer_state().target_window
					local new_target = vim.api.nvim_win_call(cur_target, function()
						vim.cmd(direction .. " split")
						return vim.api.nvim_get_current_win()
					end)
					MiniFiles.set_target_window(new_target)
					MiniFiles.go_in({ close_on_file = true })
				end
				vim.keymap.set("n", lhs, rhs, { buffer = buf_id, desc = "Open in " .. direction .. " split" })
			end

			vim.api.nvim_create_autocmd("User", {
				pattern = "MiniFilesBufferCreate",
				callback = function(args)
					local buf_id = args.data.buf_id

					vim.keymap.set("n", "<CR>", function()
						MiniFiles.go_in({ close_on_file = true })
					end, { buffer = buf_id, desc = "Open file or enter dir" })

					map_split(buf_id, "<C-v>", "vertical")
					map_split(buf_id, "<C-x>", "horizontal")
				end,
			})
		end,
	},
})
