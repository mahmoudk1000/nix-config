require("lze").load({
	{
		"lualine.nvim",
		event = "DeferredUIEnter",
		after = function()
			local lsp_progress = ""
			vim.api.nvim_create_autocmd("LspProgress", {
				group = vim.api.nvim_create_augroup("LualineLspProgress", { clear = true }),
				callback = function(ev)
					local value = ev.data.params.value
					if value.kind == "end" then
						lsp_progress = ""
					else
						local pct = value.percentage and string.format(" %d%%", value.percentage) or ""
						lsp_progress = (value.title or "") .. pct
					end
					require("lualine").refresh({ place = { "statusline" } })
				end,
			})

			require("lualine").setup({
				options = {
					theme = {
						normal = { a = "LuaLineNormalA", b = "LuaLineNormalB", c = "LuaLineNormalC" },
						insert = { a = "LuaLineInsertA" },
						visual = { a = "LuaLineVisualA" },
						replace = { a = "LuaLineReplaceA" },
					},
					icons_enabled = true,
					always_divide_middle = true,
					globalstatus = true,
					component_separators = { left = " ", right = " " },
					section_separators = { right = " ", left = " " },
					disabled_filetypes = {
						statusline = { "alpha" },
						winbar = { "alpha", "toggleterm", "minifiles" },
					},
					refresh = {
						statusline = 1000,
					},
				},
				winbar = {
					lualine_c = {
						{
							function()
								return " "
							end,
							padding = 0,
							color = "WinBar",
						},
						{
							"filename",
							path = 1,
							color = "NormalFloat",
							padding = { left = 1, right = 1 },
							symbols = { modified = "[+]", readonly = "[RO]" },
						},
					},
				},
				inactive_winbar = {
					lualine_c = {
						{
							function()
								return " "
							end,
							padding = 0,
							color = "WinBarNC",
						},
						{
							"filename",
							path = 1,
							color = "NormalFloat",
							padding = { left = 1, right = 1 },
							symbols = { modified = "[+]", readonly = "[RO]" },
						},
					},
				},
				sections = {
					lualine_a = {
						{ "mode", icon = " " },
					},
					lualine_b = {},
					lualine_c = {
						{ "filename", path = 4 },
						{ "branch", icon = "" },
					},
					lualine_x = {
						{
							function()
								return lsp_progress
							end,
							cond = function()
								return lsp_progress ~= ""
							end,
						},
						{
							"diagnostics",
							sources = { "nvim_diagnostic" },
							colored = true,
							symbols = { error = "󰅚 ", warn = " ", info = " ", hint = "󰛩 " },
						},
						"diff",
						{
							"filetype",
							icons_enabled = false,
							colored = false,
							fmt = function(str)
								return string.upper(str)
							end,
						},
						{
							function()
								local cur = vim.fn.line(".")
								local total = vim.fn.line("$")
								if cur == 1 then
									return string.format("Top/%d", total)
								elseif cur == total then
									return string.format("Bot/%d", total)
								else
									return string.format("%d/%d", cur, total)
								end
							end,
						},
					},
					lualine_y = {},
					lualine_z = {},
				},
				extensions = {
					"toggleterm",
				},
			})
		end,
	},
})
