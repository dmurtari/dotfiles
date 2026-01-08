local function keymap(mode, lhs, rhs, desc)
	vim.keymap.set(mode, lhs, rhs, { desc = desc, noremap = true, silent = true })
end
local opts = { noremap = true, silent = true }

-- Custom
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Pane left", remap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Pane down", remap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Pane up", remap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Pane right", remap = true })
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })

-- Leader key
keymap("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Telescope
keymap("n", "<leader><Space>", function()
	require("fzf-lua").files()
end, "Find files")
keymap("n", "<leader>ff", function()
	require("fzf-lua").files()
end, "Find files")
keymap("n", "<leader>fb", function()
	require("fzf-lua").buffers()
end, "Search in buffer")
keymap("n", "<leader>fg", function()
	require("fzf-lua").tags()
end, "Find tags")
keymap("n", "<leader>fd", function() end, "Grep string")
keymap("n", "<leader>fp", function()
	require("fzf-lua").live_grep()
end, "Live grep")
keymap("n", "<leader>fs", function()
	require("fzf-lua").lsp_document_symbols()
end, "LSP Symbols in the current buffer")

-- Snack
keymap("n", "<leader>gg", function()
	require("snacks").lazygit.open()
end, "Lazygit")

-- Spectre
keymap("n", "<leader>S", '<cmd>lua require("spectre").toggle()<CR>', "Toggle Spectre")
keymap("n", "<leader>sw", '<cmd>lua require("spectre").open_visual({select_word=true})<CR>', "Search current word")
keymap("v", "<leader>sw", '<esc><cmd>lua require("spectre").open_visual()<CR>', "Search current word")
keymap(
	"n",
	"<leader>sp",
	'<cmd>lua require("spectre").open_file_search({select_word=true})<CR>',
	"Search on current file"
)

-- Neo-tree
keymap("n", "<leader>ft", "<cmd>Neotree toggle<cr>", "Toggle file tree")

-- Quick file switching
keymap("n", "<leader>qq", "<C-^>", "Switch to last-viewed file")

-- Persistence
keymap("n", "<leader>ss", function()
	require("persistence").load()
end, "Load previous session for current directory")
keymap("n", "<leader>sS", function()
	require("persistence").select()
end, "Select session to load")
keymap("n", "<leader>sl", function()
	require("persistence").load({ last = true })
end, "Load last session")

-- Tabs
keymap("n", "<A-,>", "<Cmd>BufferPrevious<CR>", "Buffer Previous")
keymap("n", "<A-.>", "<Cmd>BufferNext<CR>", "Buffer Next")
keymap("n", "tt", "<Cmd>BufferPick<CR>", "Pick Buffer")
keymap("n", "T", "<Cmd>BufferPick<CR>", "Pick Buffer")
keymap("n", "td", "<Cmd>BufferPickDelete<CR>", "Pick Delete Buffer")
keymap("n", "<A-1>", "<Cmd>BufferGoto 1<CR>")
keymap("n", "<A-2>", "<Cmd>BufferGoto 2<CR>")
keymap("n", "<A-3>", "<Cmd>BufferGoto 3<CR>")
keymap("n", "<A-4>", "<Cmd>BufferGoto 4<CR>")
keymap("n", "<A-5>", "<Cmd>BufferGoto 5<CR>")
keymap("n", "<A-6>", "<Cmd>BufferGoto 6<CR>")
keymap("n", "<A-7>", "<Cmd>BufferGoto 7<CR>")
keymap("n", "<A-8>", "<Cmd>BufferGoto 8<CR>")
keymap("n", "<A-9>", "<Cmd>BufferGoto 9<CR>")
keymap("n", "<A-0>", "<Cmd>BufferLast<CR>")
keymap("n", "<leader>w", "<Cmd>BufferClose<CR>", "Close buffer")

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
vim.keymap.set({ "n", "v" }, "<C-a>", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true })

-- Expand 'cc' into 'CodeCompanion' in the command line
vim.cmd([[cab cc CodeCompanion]])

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

keymap("n", "[c", function()
	require("gitsigns").prev_hunk()
end, "Previous hunk")
keymap("n", "]c", function()
	require("gitsigns").next_hunk()
end, "Next hunk")
keymap("n", "<leader>di", function()
	require("gitsigns").preview_hunk_inline()
end, "Preview Hunk Inline")
keymap("n", "<leader>dp", function()
	require("gitsigns").preview_hunk()
end, "Preview Hunk (Popup)")
