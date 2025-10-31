local function keymap(mode, lhs, rhs, desc)
	vim.keymap.set(mode, lhs, rhs, { desc = desc, noremap = true, silent = true })
end

-- Custom
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Pane left", remap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Pane down", remap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Pane up", remap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Pane right", remap = true })

-- Leader key
keymap("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Telescope
keymap("n", "<leader>fr", function()
	require("telescope.builtin").buffers({ sort_lastused = true })
end, "Recent buffers")
keymap("n", "<leader>ff", function()
	require("telescope.builtin").find_files({
		find_command = { "rg", "--files", "--hidden", "-g", "!node_modules/**", "-g", "!.git/**" },
	})
end, "Find files")
keymap("n", "<leader>fb", function()
	require("telescope.builtin").current_buffer_fuzzy_find()
end, "Search in buffer")
keymap("n", "<leader>sh", function()
	require("telescope.builtin").help_tags()
end, "Help tags")
keymap("n", "<leader>fg", function()
	require("telescope.builtin").tags()
end, "Find tags")
keymap("n", "<leader>fd", function()
	require("telescope.builtin").grep_string()
end, "Grep string")
keymap("n", "<leader>fp", function()
	require("telescope.builtin").live_grep()
end, "Live grep")
keymap("n", "<leader>fo", function()
	require("telescope.builtin").oldfiles()
end, "Old files")

-- Neo-tree
keymap("n", "<leader>ft", "<cmd>Neotree toggle<cr>", "Toggle file tree")

-- Formatting
keymap("", "<leader>FF", function()
	require("conform").format({ async = true })
end, "Format buffer")

-- Which-key
keymap("n", "<leader>?", function()
	require("which-key").show({ global = false })
end, "Buffer keymaps")

-- Copilot
vim.g.copilot_no_tab_map = true
vim.api.nvim_set_keymap("i", "<C-J>", 'copilot#Accept("<CR>")', { silent = true, expr = true })

-- Package Info
keymap("n", "<leader>ns", "<cmd>lua require('package-info').show()<cr>", "Show package info")

-- LSP keymaps (buffer-specific, set up when LSP attaches)
local function setup_lsp_keymaps(bufnr)
	local bufmap = function(mode, lhs, rhs, desc)
		vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
	end

	bufmap("n", "gh", vim.lsp.buf.hover, "LSP hover")
	bufmap("n", "gd", vim.lsp.buf.definition, "Go to definition")
	bufmap("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
	bufmap("n", "gI", vim.lsp.buf.implementation, "Go to implementation")
	bufmap("n", "gy", vim.lsp.buf.type_definition, "Go to type definition")
	bufmap("n", "gA", vim.lsp.buf.references, "Find references")
	bufmap("n", "gs", vim.lsp.buf.signature_help, "Signature help")
	bufmap("n", "cd", vim.lsp.buf.rename, "Rename symbol")
	bufmap("n", "g.", vim.lsp.buf.code_action, "Code actions")
	bufmap("n", "gl", vim.diagnostic.open_float, "Show diagnostics")
	bufmap("n", "g[", vim.diagnostic.goto_prev, "Previous diagnostic")
	bufmap("n", "g]", vim.diagnostic.goto_next, "Next diagnostic")
end

-- Set up LSP keymaps when LSP attaches
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		setup_lsp_keymaps(args.buf)
	end,
})

-- Gitsigns keymaps (buffer-specific, set up by gitsigns on_attach)
local function setup_gitsigns_keymaps(bufnr)
	local gs = package.loaded.gitsigns
	vim.keymap.set("n", "[c", gs.prev_hunk, { buffer = bufnr, desc = "Previous hunk" })
	vim.keymap.set("n", "]c", gs.next_hunk, { buffer = bufnr, desc = "Next hunk" })
end

-- Export function for use in plugin configs
return {
	setup_gitsigns_keymaps = setup_gitsigns_keymaps,
}
