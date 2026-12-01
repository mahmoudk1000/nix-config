require("lze").load({
	{
		"nvim-lint",
		event = { "BufReadPost", "BufNewFile", "BufWritePost" },
		after = function()
			require("lint").linters_by_ft = {
				ansible = { "ansible_lint" },
				astro = { "biomejs" },
				css = { "biomejs" },
				dockerfile = { "hadolint" },
				go = { "golangcilint" },
				javascript = { "biomejs" },
				javascriptreact = { "biomejs" },
				make = { "checkmake" },
				markdown = { "markdownlint" },
				nix = { "deadnix", "nix", "statix" },
				python = { "ruff" },
				sh = { "shellcheck" },
				terraform = { "tfsec", "trivy", "terraform_validate", "tflint" },
				tex = { "chktex" },
				tf = { "tfsec", "trivy", "terraform_validate", "tflint" },
				typescript = { "biomejs" },
				typescriptreact = { "biomejs" },
				yaml = { "yamllint" },
				zsh = { "shellcheck" },
				html = { "htmlhint" },
			}

			vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
				group = vim.api.nvim_create_augroup("lint", { clear = true }),
				callback = function()
					local lint = require("lint")
					lint.try_lint()
					lint.try_lint("typos")
				end,
			})
		end,
	},
})
