return {
	{
		"nvim-lua/plenary.nvim",
	},
	{
		"nvim-tree/nvim-web-devicons",
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			auto_integrations = true,
		},
		config = function()
			vim.cmd([[colorscheme catppuccin]])
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		branch = "master",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-fzf-native.nvim",
		},
		config = function()
			local telescope = require("telescope")
			telescope.setup({})
			telescope.load_extension("fzf")
		end,
	},
	{
		"nvim-telescope/telescope-fzf-native.nvim",
		build = "make",
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		lazy = false,
		config = function()
			require("neo-tree").setup({
				close_if_last_window = false,
				window = {
					width = 30,
				},
				filesystem = {
					filtered_items = {
						visible = false,
						hide_gitignored = true,
						hide_dotfiles = false,
						hide_by_name = {
							".github",
							".gitignore",
							"package-lock.json",
							".changeset",
							".prettierrc.json",
						},
						never_show = { ".git" },
					},
					follow_current_file = {
						enabled = true,
						leave_dirs_open = true,
					},
					use_libuv_file_watcher = true,
				},
			})
		end,
	},
	{
		"saghen/blink.cmp",
		build = "cargo +nightly build --release",
		dependencies = { "rafamadriz/friendly-snippets" },
		opts = {
			keymap = { preset = "default" },
			appearance = {
				nerd_font_variant = "mono",
			},
			completion = { documentation = { auto_show = true } },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
		opts_extend = { "sources.default" },
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			{ "mason-org/mason.nvim" },
			"neovim/nvim-lspconfig",
		},
		config = function()
			local vue_language_server_path = vim.fn.stdpath("data")
				.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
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
					"lua_ls",
					"pyright",
					"vue_ls",
					"eslint",
					"ts_ls",
					"vtsls",
				},
				automatic_enable = {
					exclude = { "vtsls", "vue_ls", "ts_ls" },
				},
			})

			vim.lsp.config("vtsls", vtsls_config)
			vim.lsp.config("vue_ls", vue_ls_config)
			vim.lsp.config("ts_ls", ts_ls_config)
			vim.lsp.enable({ "vtsls", "vue_ls" })
		end,
	},
	-- {
	-- 	"neovim/nvim-lspconfig",
	-- },
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					javascript = { "prettierd", "prettier", stop_after_first = true },
					typescript = { "prettierd", "prettier", stop_after_first = true },
					vue = { "prettierd", "prettier", stop_after_first = true },
					python = { "ruff_format" },
				},
				default_format_opts = {
					lsp_format = "fallback",
				},
				format_on_save = { timeout_ms = 500 },
			})
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		branch = "main",
		build = ":TSUpdate",
		config = function()
			local parser_installed = {
				"python",
				"go",
				"c",
				"css",
				"html",
				"lua",
				"vim",
				"vimdoc",
				"tsx",
				"query",
				"markdown_inline",
				"markdown",
				"vue",
				"typescript",
				"javascript",
			}

			vim.defer_fn(function()
				require("nvim-treesitter").install(parser_installed)
			end, 300000)
			require("nvim-treesitter").update()

			vim.api.nvim_create_autocmd("FileType", {
				desc = "User: enable treesitter highlighting",
				callback = function(ctx)
					local hasStarted = pcall(vim.treesitter.start)
					local noIndent = {}
					if hasStarted and not vim.list_contains(noIndent, ctx.match) then
						vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		dependencies = "nvim-treesitter/nvim-treesitter",
		branch = "main",
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = {
					lookahead = true,
					include_surrounding_whitespace = false,
				},
			})
		end,
	},
	{
		"nvim-mini/mini.snippets",
		version = false,
		config = function()
			require("mini.snippets").setup({})
		end,
	},
	{
		"nvim-mini/mini.pairs",
		version = false,
		config = function()
			require("mini.pairs").setup({})
		end,
	},
	{
		"nvim-mini/mini.pick",
		version = false,
		config = function()
			require("mini.pick").setup({})
			vim.ui.select = require("mini.pick").ui_select
		end,
	},
	{
		"folke/persistence.nvim",
		event = "BufReadPre", -- this will only start session saving when an actual file was opened
		opts = {
			options = { "globals" },
			pre_save = function()
				vim.api.nvim_exec_autocmds("User", { pattern = "SessionSavePre" })
			end,
		},
	},
	{
		"nvim-mini/mini.move",
		version = false,
		config = function()
			require("mini.move").setup({})
		end,
	},
	{
		"nvim-mini/mini.diff",
		config = function()
			local diff = require("mini.diff")
			diff.setup({
				-- Disabled by default
				source = diff.gen_source.none(),
			})
		end,
	},
	{
		"tpope/vim-fugitive",
	},
	{
		"lewis6991/gitsigns.nvim",
		config = function()
			local keymaps = require("config.keymaps")
			require("gitsigns").setup({
				signs = {
					add = { text = "+" },
					change = { text = "~" },
					delete = { text = "_" },
					topdelete = { text = "‾" },
					changedelete = { text = "~" },
				},
				on_attach = keymaps.setup_gitsigns_keymaps,
				current_line_blame = true, -- Toggle with `:Gitsigns toggle_current_line_blame`
				current_line_blame_opts = {
					virt_text = true,
					virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
					delay = 1000,
					ignore_whitespace = false,
					virt_text_priority = 100,
					use_focus = true,
				},
			})
		end,
	},
	{
		"folke/which-key.nvim",
		event = "VimEnter",
		opts = {
			preset = "helix",
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		config = function()
			require("lualine").setup({})
		end,
	},
	{
		"copilotlsp-nvim/copilot-lsp",
	},
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		requires = {
			"copilotlsp-nvim/copilot-lsp",
		},
		config = function()
			require("copilot").setup({})
		end,
	},
	{
		"OXY2DEV/markview.nvim",
		lazy = false,
		opts = {
			preview = {
				filetypes = { "markdown", "codecompanion" },
				ignore_buftypes = {},
			},
		},
	},
	{
		"olimorris/codecompanion.nvim",
		opts = {
			strategies = {
				chat = {
					adapter = {
						name = "copilot",
						model = "claude-sonnet-4",
					},
					keymaps = {
						options = {
							modes = { n = "?" },
							callback = function()
								require("which-key").show({ global = false })
							end,
							description = "Codecompanion Keymaps",
							hide = true,
						},
						completion = {
							modes = { i = "<C-_>" },
							index = 1,
							callback = "keymaps.completion",
							description = "Completion menu",
						},
						send = {
							modes = {
								n = { "<CR>", "<C-s>" },
								i = "<C-s>",
							},
							index = 2,
							callback = "keymaps.send",
							description = "Send message",
						},
						regenerate = {
							modes = { n = "<leader>ar" },
							index = 3,
							callback = "keymaps.regenerate",
							description = "Regenerate last response",
						},
						close = {
							modes = {
								n = "<C-c>",
								i = "<C-c>",
							},
							index = 4,
							callback = "keymaps.close",
							description = "Close chat",
						},
						stop = {
							modes = { n = "q" },
							index = 5,
							callback = "keymaps.stop",
							description = "Stop request",
						},
						clear = {
							modes = { n = "<leader>ax" },
							index = 6,
							callback = "keymaps.clear",
							description = "Clear chat",
						},
						codeblock = {
							modes = { n = "<leader>ac" },
							index = 7,
							callback = "keymaps.codeblock",
							description = "Insert codeblock",
						},
						yank_code = {
							modes = { n = "<leader>ay" },
							index = 8,
							callback = "keymaps.yank_code",
							description = "Yank code",
						},
						pin = {
							modes = { n = "<leader>ap" },
							index = 9,
							callback = "keymaps.pin_context",
							description = "Pin context",
						},
						watch = {
							modes = { n = "<leader>aw" },
							index = 10,
							callback = "keymaps.toggle_watch",
							description = "Watch buffer",
						},
						next_chat = {
							modes = { n = "}" },
							index = 11,
							callback = "keymaps.next_chat",
							description = "Next chat",
						},
						previous_chat = {
							modes = { n = "{" },
							index = 12,
							callback = "keymaps.previous_chat",
							description = "Previous chat",
						},
						next_header = {
							modes = { n = "]]" },
							index = 13,
							callback = "keymaps.next_header",
							description = "Next header",
						},
						previous_header = {
							modes = { n = "[[" },
							index = 14,
							callback = "keymaps.previous_header",
							description = "Previous header",
						},
						change_adapter = {
							modes = { n = "<leader>aa" },
							index = 15,
							callback = "keymaps.change_adapter",
							description = "Change adapter",
						},
						fold_code = {
							modes = { n = "<leader>af" },
							index = 15,
							callback = "keymaps.fold_code",
							description = "Fold code",
						},
						debug = {
							modes = { n = "<leader>ad" },
							index = 16,
							callback = "keymaps.debug",
							description = "View debug info",
						},
						system_prompt = {
							modes = { n = "<leader>as" },
							index = 17,
							callback = "keymaps.toggle_system_prompt",
							description = "Toggle system prompt",
						},
						memory = {
							modes = { n = "<leader>aM" },
							index = 18,
							callback = "keymaps.clear_memory",
							description = "Clear memory",
						},
						yolo_mode = {
							modes = { n = "<leader>ay" },
							index = 19,
							callback = "keymaps.yolo_mode",
							description = "YOLO mode toggle",
						},
						goto_file_under_cursor = {
							modes = { n = "<leader>aR" },
							index = 20,
							callback = "keymaps.goto_file_under_cursor",
							description = "Open file under cursor",
						},
						copilot_stats = {
							modes = { n = "<leader>aS" },
							index = 21,
							callback = "keymaps.copilot_stats",
							description = "Show Copilot statistics",
						},
						super_diff = {
							modes = { n = "<leader>aD" },
							index = 22,
							callback = "keymaps.super_diff",
							description = "Show Super Diff",
						},
					},
				},
			},
			display = {
				chat = {
					window = { width = 0.25 },
				},
			},
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
	},
	{
		"folke/sidekick.nvim",
		opts = {},
		keys = {
			{
				"<tab>",
				function()
					-- if there is a next edit, jump to it, otherwise apply it if any
					if not require("sidekick").nes_jump_or_apply() then
						return "<Tab>" -- fallback to normal tab
					end
				end,
				expr = true,
				desc = "Goto/Apply Next Edit Suggestion",
			},
			{
				"<c-.>",
				function()
					require("sidekick.cli").toggle()
				end,
				desc = "Sidekick Toggle",
				mode = { "n", "t", "i", "x" },
			},
			{
				"<leader>aa",
				function()
					require("sidekick.cli").toggle()
				end,
				desc = "Sidekick Toggle CLI",
			},
			{
				"<leader>as",
				function()
					require("sidekick.cli").select()
				end,
				-- Or to select only installed tools:
				-- require("sidekick.cli").select({ filter = { installed = true } })
				desc = "Select CLI",
			},
			{
				"<leader>ad",
				function()
					require("sidekick.cli").close()
				end,
				desc = "Detach a CLI Session",
			},
			{
				"<leader>at",
				function()
					require("sidekick.cli").send({ msg = "{this}" })
				end,
				mode = { "x", "n" },
				desc = "Send This",
			},
			{
				"<leader>af",
				function()
					require("sidekick.cli").send({ msg = "{file}" })
				end,
				desc = "Send File",
			},
			{
				"<leader>av",
				function()
					require("sidekick.cli").send({ msg = "{selection}" })
				end,
				mode = { "x" },
				desc = "Send Visual Selection",
			},
			{
				"<leader>ap",
				function()
					require("sidekick.cli").prompt()
				end,
				mode = { "n", "x" },
				desc = "Sidekick Select Prompt",
			},
		},
	},
	{
		"JoosepAlviste/nvim-ts-context-commentstring",
		dependencies = { "numToStr/Comment.nvim" },
		config = function()
			require("ts_context_commentstring").setup({
				enable_autocmd = false,
			})
			require("Comment").setup({
				pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
			})
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		config = function()
			require("ibl").setup()
		end,
	},
	{
		"vuki656/package-info.nvim",
		config = function()
			require("package-info").setup({})
		end,
	},
	{
		"romgrk/barbar.nvim",
		dependencies = {
			"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
			"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
		},
		init = function()
			vim.g.barbar_auto_setup = false
		end,
		opts = {
			maximum_length = 20,
			-- lazy.nvim will automatically call setup for you. put your options here, anything missing will use the default:
			-- animation = true,
			-- insert_at_start = true,
			-- …etc.
		},
		version = "^1.0.0", -- optional: only update when a new 1.x version is released
	},
}
