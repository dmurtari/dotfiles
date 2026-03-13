return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			{ "mason-org/mason.nvim" },
			"neovim/nvim-lspconfig",
		},
		config = function()
			local vue_language_server_path = vim.fn.stdpath("data")
				.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

			local function get_python_path(workspace)
				local path = require("lspconfig.util").path
				-- Search upward from workspace to find .venv
				local dir = workspace
				while dir ~= "/" do
					local venv_python = path.join(dir, ".venv", "bin", "python")
					if vim.uv.fs_stat(venv_python) then
						return venv_python
					end
					dir = vim.fn.fnamemodify(dir, ":h")
				end
				-- Fallback to system Python
				return vim.fn.exepath("python3") or vim.fn.exepath("python") or "python"
			end

			local tsserver_filetypes = { "typescript", "javascript", "vue", "tsx" }
			local vue_plugin = {
				name = "@vue/typescript-plugin",
				location = vue_language_server_path,
				languages = { "vue" },
				configNamespace = "typescript",
			}

			local vtsls_config = {
				settings = {
					vtsls = {
						tsserver = {
							globalPlugins = {
								vue_plugin,
							},
						},
					},
				},
				filetypes = tsserver_filetypes,
			}

			local ts_ls_config = {
				init_options = {
					plugins = {
						vue_plugin,
					},
				},
				filetypes = tsserver_filetypes,
			}

			local vue_ls_config = {}

			require("mason").setup({})
			require("mason-lspconfig").setup({
				ensure_installed = {
					"eslint",
					"lua_ls",
					"pyright",
					"rust_analyzer",
					"svelte",
					"ts_ls",
					"vtsls",
					"vue_ls",
				},
				automatic_enable = {
					exclude = { "vtsls", "vue_ls", "ts_ls" },
				},
			})

			vim.lsp.config("vtsls", vtsls_config)
			vim.lsp.config("vue_ls", vue_ls_config)
			vim.lsp.config("ts_ls", ts_ls_config)

			vim.lsp.config("pyright", {
				before_init = function(_, config)
					config.settings.python.pythonPath = get_python_path(config.root_dir)
				end,
				settings = {
					python = {
						analysis = {
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
						},
					},
				},
			})

			vim.lsp.enable({ "vtsls", "vue_ls" })
		end,
	},
}
