return {
	{
		"nvim-telescope/telescope.nvim",
		branch = "master",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-fzf-native.nvim",
		},
		config = function()
			local telescope = require("telescope")
			local find_command = { "rg", "--files", "--hidden", "-g", "!node_modules/**", "-g", "!.git/**" }

			-- Load extensions
			telescope.load_extension("fzf")

			-- Keymaps
			vim.keymap.set("n", "<leader>fr", function()
				require("telescope.builtin").buffers({ sort_lastused = true })
			end)
			vim.keymap.set("n", "<leader>ff", function()
				require("telescope.builtin").find_files({
					find_command = find_command,
				})
			end)
			vim.keymap.set("n", "<leader>fb", function()
				require("telescope.builtin").current_buffer_fuzzy_find()
			end)
			vim.keymap.set("n", "<leader>sh", function()
				require("telescope.builtin").help_tags()
			end)
			vim.keymap.set("n", "<leader>ft", function()
				require("telescope.builtin").tags()
			end)
			vim.keymap.set("n", "<leader>fd", function()
				require("telescope.builtin").grep_string()
			end)
			vim.keymap.set("n", "<leader>fp", function()
				require("telescope.builtin").live_grep()
			end)
			vim.keymap.set("n", "<leader>?", function()
				require("telescope.builtin").oldfiles()
			end)
		end,
	},
	{
		"nvim-telescope/telescope-fzf-native.nvim",
		build = "make",
	},
}
