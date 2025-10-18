return {
	"vuki656/package-info.nvim",
	opts = {},
	keys = {
		{
			"n",
			"<leader>ns",
			"<cmd>lua require('package-info').show()<cr>",
			{ silent = true, noremap = true },
		},
	},
}
