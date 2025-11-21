local group = vim.api.nvim_create_augroup("PersistenceSession", { clear = true })
vim.api.nvim_create_autocmd("User", {
	group = group,
	pattern = "PersistenceSavePre",
	callback = function()
		vim.cmd("Neotree close")
	end,
})
vim.api.nvim_create_autocmd("User", {
	group = group,
	pattern = "PersistenceLoadPre",
	callback = function()
		vim.cmd("Neotree close")
	end,
})
vim.api.nvim_create_autocmd("User", {
	group = group,
	pattern = "PersistenceLoadPost",
	callback = function()
		vim.cmd("Neotree")
	end,
})
