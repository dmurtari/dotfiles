return {
	{
		"nvim-mini/mini.completion",
		version = false,
		opts = {},
	},
	{
		"nvim-mini/mini.snippets",
		version = false,
		opts = {},
	},
	{
		"nvim-mini/mini.pairs",
		version = false,
		opts = {},
	},
	{
		"nvim-mini/mini.pick",
		version = false,
		opts = {},
		config = function()
			vim.ui.select = require("mini.pick").ui_select
		end,
	},
}
