----------------------------------------------------------
-- Vue Config
----------------------------------------------------------
local vue_language_server_path = vim.fn.stdpath("data")
	.. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
local tsserver_filetypes = { "typescript", "javascript", "vue" }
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

----------------------------------------------------------
-- Python Config
----------------------------------------------------------
local function set_python_path(command)
  local path = command.args
  local clients = vim.lsp.get_clients {
    bufnr = vim.api.nvim_get_current_buf(),
    name = 'pyright',
  }
  for _, client in ipairs(clients) do
    if client.settings then
      client.settings.python = vim.tbl_deep_extend('force', client.settings.python, { pythonPath = path })
    else
      client.config.settings = vim.tbl_deep_extend('force', client.config.settings, { python = { pythonPath = path } })
    end
    client:notify('workspace/didChangeConfiguration', { settings = nil })
  end
end

----------------------------------------------------------
-- General Plugin Config 
----------------------------------------------------------

local function on_attach(args)
	local bufmap = function(mode, lhs, rhs)
		local opts = { buffer = true }
		vim.keymap.set(mode, lhs, rhs, opts)
	end

	-- local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
	-- require("lsp-format").on_attach(client, args.buf)

	bufmap("n", "gh", "<cmd>lua vim.lsp.buf.hover()<cr>")
	bufmap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<cr>")
	bufmap("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<cr>")
	bufmap("n", "gI", "<cmd>lua vim.lsp.buf.implementation()<cr>")
	bufmap("n", "gy", "<cmd>lua vim.lsp.buf.type_definition()<cr>")
	bufmap("n", "gA", "<cmd>lua vim.lsp.buf.references()<cr>")
	bufmap("n", "gs", "<cmd>lua vim.lsp.buf.signature_help()<cr>")
	bufmap("n", "cd", "<cmd>lua vim.lsp.buf.rename()<cr>")
	-- bufmap({ 'n', 'x' }, '<leader>FF', '<cmd>lua vim.lsp.buf.format({async = true})<cr>')
	bufmap("n", "g.", "<cmd>lua vim.lsp.buf.code_action()<cr>")
	bufmap("n", "gl", "<cmd>lua vim.diagnostic.open_float()<cr>")
	bufmap("n", "g[", "<cmd>lua vim.diagnostic.goto_prev()<cr>")
	bufmap("n", "g]", "<cmd>lua vim.diagnostic.goto_next()<cr>")
end

return {
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = { "lua_ls", "pyright", "vue_ls", "eslint", "ts_ls", "vtsls" },
			automatic_enable = {
				exclude = { "vtsls" },
			},
		},
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
		config = function()
			vim.api.nvim_create_autocmd("LspAttach", {
				group = group,
				desc = "LSP actions",
				callback = on_attach,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.lsp.config("vtsls", vtsls_config)
			vim.lsp.config("vue_ls", vue_ls_config)
			vim.lsp.config("ts_ls", ts_ls_config)
			vim.lsp.enable({ "vtsls", "vue_ls" })
		end,
		keys = {},
	},
	-- {
	--   "lukas-reineke/lsp-format.nvim",
	--   opts = {}
	-- }
}
