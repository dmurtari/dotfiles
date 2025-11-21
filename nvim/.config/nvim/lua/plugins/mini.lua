return {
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
}
