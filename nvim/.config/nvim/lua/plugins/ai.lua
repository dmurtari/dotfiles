return {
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
		"olimorris/codecompanion.nvim",
		version = "17.33.0",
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
			extensions = {
				history = {
					enabled = true,
					opts = {
						keymap = "<leader>ah",
						-- Keymap to save the current chat manually (when auto_save is disabled)
						save_chat_keymap = "sc",
						-- Save all chats by default (disable to save only manually using 'sc')
						auto_save = true,
						-- Number of days after which chats are automatically deleted (0 to disable)
						expiration_days = 0,
						-- Picker interface (auto resolved to a valid picker)
						picker = "fzf-lua", --- ("telescope", "snacks", "fzf-lua", or "default")
						---Optional filter function to control which chats are shown when browsing
						chat_filter = nil, -- function(chat_data) return boolean end
						-- Customize picker keymaps (optional)
						picker_keymaps = {
							rename = { n = "r", i = "<M-r>" },
							delete = { n = "d", i = "<M-d>" },
							duplicate = { n = "<C-y>", i = "<C-y>" },
						},
						---Automatically generate titles for new chats
						auto_generate_title = true,
						title_generation_opts = {
							---Adapter for generating titles (defaults to current chat adapter)
							adapter = nil, -- "copilot"
							---Model for generating titles (defaults to current chat model)
							model = nil, -- "gpt-4o"
							---Number of user prompts after which to refresh the title (0 to disable)
							refresh_every_n_prompts = 0, -- e.g., 3 to refresh after every 3rd user prompt
							---Maximum number of times to refresh the title (default: 3)
							max_refreshes = 3,
							format_title = function(original_title)
								-- this can be a custom function that applies some custom
								-- formatting to the title.
								return original_title
							end,
						},
						---On exiting and entering neovim, loads the last chat on opening chat
						continue_last_chat = false,
						---When chat is cleared with `gx` delete the chat from history
						delete_on_clearing_chat = false,
						---Directory path to save the chats
						dir_to_save = vim.fn.stdpath("data") .. "/codecompanion-history",
						---Enable detailed logging for history extension
						enable_logging = false,

						-- Summary system
						summary = {
							-- Keymap to generate summary for current chat (default: "gcs")
							create_summary_keymap = "gcs",
							-- Keymap to browse summaries (default: "gbs")
							browse_summaries_keymap = "gbs",

							generation_opts = {
								adapter = nil, -- defaults to current chat adapter
								model = nil, -- defaults to current chat model
								context_size = 90000, -- max tokens that the model supports
								include_references = true, -- include slash command content
								include_tool_outputs = true, -- include tool execution results
								system_prompt = nil, -- custom system prompt (string or function)
								format_summary = nil, -- custom function to format generated summary e.g to remove <think/> tags from summary
							},
						},
					},
				},
			},
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
			"ravitemer/codecompanion-history.nvim",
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
}
