require("lze").load({
	{
		"nvim-lspconfig",
		priority = 90,
		on_require = { "lspconfig" },
		lsp = function(plugin)
			local capabilities = require("blink.cmp").get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities())
			capabilities.general.positionEncodings = { "utf-16" }

			local config = plugin.lsp or {}
			config.capabilities = capabilities

			vim.lsp.config(plugin.name, config)
			vim.lsp.enable(plugin.name)
		end,
		before = function(_)
			vim.lsp.config("*", {
				on_attach = function(_, bufnr)
					local opts = { buffer = bufnr }

					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
					vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
					vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, opts)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
					vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
					vim.keymap.set("n", "<leader>ds", vim.lsp.buf.document_symbol, opts)
					vim.keymap.set("n", "<leader>ws", vim.lsp.buf.workspace_symbol, opts)
				end,
			})
			vim.diagnostic.config({
				virtual_text = true,
				signs = true,
				underline = true,
				float = {
					border = "rounded",
					source = true,
				},
			})
		end,
	},

	{
		"bashls",
		lsp = {
			filetypes = { "sh", "bash" },
		},
	},

	{
		"ts_ls",
		lsp = {
			settings = {
				ts = {
					format = {
						enable = true,
						indentSize = 2,
						tabSize = 2,
					},
				},
			},
		},
	},

	{
		"biome",
		lsp = {
			settings = {
				biome = {
					format = {
						indentStyle = "space",
						indentSize = 2,
					},
				},
			},
		},
	},

	{
		"tailwindcss",
		lsp = {},
	},

	{
		"jsonls",
		lsp = {
			filetypes = { "json", "jsonc" },
		},
	},

	{
		"sqls",
		lsp = {
			filetypes = { "sql", "mysql" },
		},
	},

	{
		"marksman",
		lsp = {
			filetypes = { "markdown", "markdown.mdx" },
		},
	},

	{
		"yamlls",
		lsp = {
			filetypes = { "yaml", "yml" },
			before_init = function(_, config)
				config.settings.yaml.schemas = config.settings.yaml.schemas or {}
			end,
			settings = {
				redhat = {
					telemetry = { enabled = false },
				},
				yaml = {
					validate = true,
					hover = true,
					completion = true,
					schemaStore = {
						enable = false,
						url = "",
					},
					schemas = {
						["https://raw.githubusercontent.com/yannh/kubernetes-json-schema/master/v1.35.0-standalone-strict/all.json"] = {
							"/*.k8s.{yaml,yml}",
							"**/k8s/**/*.{yaml,yml}",
							"**/kubernetes/**/*.{yaml,yml}",
							"**/manifests/**/*.{yaml,yml}",
							"**/templates/**/*.{yaml,yml}",
							"*{deployment,service,ingress,configmap,secret,statefulset,daemonset,job,cronjob,pvc,pv,rbac,role,rolebinding,serviceaccount,namespace,hpa,pdb,networkpolicy}*.{yaml,yml}",
						},
						["https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/crds/application-crd.yaml"] = "application.{yaml,yml}",
						["https://squidfunk.github.io/mkdocs-material/schema.json"] = "mkdocs.yml",
						["https://json.schemastore.org/github-workflow.json"] = ".github/workflows/*.{yaml,yml}",
						["https://json.schemastore.org/github-action.json"] = ".github/action.{yaml,yml}",
						["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = "*docker-compose*.{yaml,yml}",
						["https://json.schemastore.org/ansible-playbook.json"] = "*play*.{yaml,yml}",
						["https://json.schemastore.org/chart.json"] = "Chart.{yaml,yml}",
						["https://json.schemastore.org/kustomization.json"] = "kustomization.{yaml,yml}",
						["https://json.schemastore.org/dependabot-v2.json"] = ".github/dependabot.{yaml,yml}",
						["https://json.schemastore.org/gitlab-ci.json"] = "*gitlab-ci*.{yaml,yml}",
						["https://json.schemastore.org/prettierrc.json"] = ".prettierrc.{yaml,yml}",
						["https://json.schemastore.org/ansible-stable-2.9.json"] = "roles/tasks/*.{yaml,yml}",
					},
					suggest = {
						parentSkeletonSelectedFirst = true,
					},
					format = {
						enable = true,
						singleQuote = false,
						bracketSpacing = true,
						proseWrap = "preserve",
						printWidth = 120,
					},
				},
			},
		},
	},

	{
		"dockerls",
		lsp = {
			filetypes = { "dockerfile" },
		},
	},

	{
		"docker_compose_language_service",
		lsp = {
			filetypes = { "yaml.docker-compose" },
		},
	},

	{
		"helm_ls",
		lsp = {
			filetypes = { "helm" },
		},
	},

	{
		"texlab",
		lsp = {
			filetypes = { "tex", "plaintex", "bib" },
		},
	},

	{
		"nil_ls",
		lsp = {
			filetypes = { "nix" },
			root_markers = { "flake.nix", ".git" },
			settings = {
				formatting = {
					command = { "nixfmt" },
				},
			},
		},
	},

	{
		"terraformls",
		lsp = {
			filetypes = { "terraform", "terraform-vars" },
		},
	},

	{
		"tflint",
		lsp = {
			filetypes = { "terraform" },
		},
	},

	{
		"jsonnet_ls",
		lsp = {
			filetypes = { "jsonnet", "libsonnet" },
		},
	},

	{
		"ruff",
		lsp = {
			filetypes = { "python" },
		},
	},

	{
		"gopls",
		lsp = {
			filetypes = { "go", "gomod", "gowork", "gotmpl" },
			cmd_env = {
				GOTELEMETRY = "off",
			},
			settings = {
				analyses = {
					unusedparams = true,
				},
				staticcheck = true,
				usePlaceholders = true,
				completeUnimported = true,
				gofumpt = true,
			},
		},
	},

	{
		"groovyls",
		lsp = {
			filetypes = { "groovy" },
			cmd = { "groovy-language-server" },
		},
	},

	{
		"lua_ls",
		lsp = {
			filetypes = { "lua" },
			settings = {
				Lua = {
					runtime = { version = "LuaJIT" },
					diagnostics = { globals = { "vim" } },
					workspace = {
						checkThirdParty = false,
						library = { vim.env.VIMRUNTIME },
					},
					telemetry = { enable = false },
				},
			},
		},
	},

	{
		"astro",
		lsp = {
			filetypes = { "astro" },
		},
	},

	{
		"qmlls",
		lsp = {
			cmd = { "qmlls", "-E" },
			filetypes = { "qml", "qmljs" },
			root_markers = { ".qmlls.ini", "shell.qml", "qmldir" },
		}
	},
})
