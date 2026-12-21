require("lze").load({
	{
		"blink.cmp",
		event = { "InsertEnter", "CmdlineEnter" },
		after = function()
			require("blink.cmp").setup({
				fuzzy = { 
					implementation = "rust"
				},
				snippets = { 
					preset = "luasnip"
				},
				appearance = {
					use_nvim_cmp_as_default = true,
				},
				keymap = {
					preset = "enter",
					["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
					["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
				},
				completion = {
					keyword = {
						range = "prefix",
					},
					list = {
						selection = { 
							preselect = true,
							auto_insert = false
						},
					},
					menu = {
						border = "rounded",
						min_width = 1,
						draw = {
							columns = {
								{ 'kind_icon', gap = 1 },
								{ 'label', 'label_description', gap = 1 },
								{ 'provider' },
							},
							components = {
								label_description = { width = { max = 30 } },
								label = { width = { max = 30 } },
								provider = {
									text = function(ctx)
										return ctx.item.source_name:sub(1, 3):upper()
									end,
								},
							},
						},
					},
					documentation = {
						auto_show = true,
						auto_show_delay_ms = 100,
						window = { 
							border = "rounded"
						},
					},
				},
				cmdline = {
					enabled = true,
					completion = { menu = { auto_show = true } },
				},
				signature = {
					enabled = true,
					window = { border = "rounded" },
				},
			})
			require("luasnip.loaders.from_vscode").lazy_load()
		end,
	},
})
