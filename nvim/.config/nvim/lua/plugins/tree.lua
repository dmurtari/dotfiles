return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false, -- neo-tree will lazily load itself
		opts = {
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
				},
			},
		},
		keys = {
			{ "<leader>ft", "<cmd>Neotree toggle<cr>", desc = "NeoTree" },
		},
	},
}
