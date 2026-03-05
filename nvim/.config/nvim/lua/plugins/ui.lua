return {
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
		"folke/which-key.nvim",
		event = "VimEnter",
		opts = {
			preset = "helix",
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = function(_, opts)
			opts.sections = opts.sections or {}
			opts.sections.lualine_c = opts.sections.lualine_c or {}

			-- Copilot status
			table.insert(opts.sections.lualine_c, {
				function()
					return " "
				end,
				color = function()
					local status = require("sidekick.status").get()
					if status then
						return status.kind == "Error" and "DiagnosticError"
							or status.busy and "DiagnosticWarn"
							or "Special"
					end
				end,
				cond = function()
					local status = require("sidekick.status")
					return status.get() ~= nil
				end,
			})
		end,
	},
	{
		"copilotlsp-nvim/copilot-lsp",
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
	{
		"nvim-pack/nvim-spectre",
	},
	{
		"petertriho/nvim-scrollbar",
		dependencies = {
			"lewis6991/gitsigns.nvim",
			"kevinhwang91/nvim-hlslens",
		},
		opts = {
			handlers = {
				gitsigns = true,
				search = true,
			},
		},
	},
}
