require("lze").load({
	{
		"terminal",
		lazy = false,
		load = function() end,
		after = function()
			local state = {
				bottom = { buf = -1, win = -1 },
				float = { buf = -1, win = -1 },
			}

			local function toggle_term(kind)
				local s = state[kind]

				if vim.api.nvim_win_is_valid(s.win) then
					vim.api.nvim_win_hide(s.win)
					return
				end

				if not vim.api.nvim_buf_is_valid(s.buf) then
					s.buf = vim.api.nvim_create_buf(false, true)
				end

				if kind == "bottom" then
					vim.cmd("botright split")
					s.win = vim.api.nvim_get_current_win()
					vim.api.nvim_win_set_buf(s.win, s.buf)
					vim.api.nvim_win_set_height(s.win, math.floor(vim.o.lines * 0.3))
					vim.wo[s.win].winhighlight = "Normal:NormalFloat"
				else
					local width = math.floor(vim.o.columns * 0.9)
					local height = math.floor(vim.o.lines * 0.85)
					s.win = vim.api.nvim_open_win(s.buf, true, {
						relative = "editor",
						width = width,
						height = height,
						col = math.floor((vim.o.columns - width) / 2),
						row = math.floor((vim.o.lines - height) / 2),
						style = "minimal",
						border = "rounded",
					})
					vim.wo[s.win].winhighlight = "NormalFloat:NormalFloat,FloatBorder:FloatBorder"
				end

				if vim.bo[s.buf].buftype ~= "terminal" then
					vim.cmd.terminal()
				end

				vim.cmd.startinsert()
			end

			vim.api.nvim_create_user_command("TermBottom", function()
				toggle_term("bottom")
			end, {})
			vim.api.nvim_create_user_command("TermFloat", function()
				toggle_term("float")
			end, {})
		end,
	},
})
