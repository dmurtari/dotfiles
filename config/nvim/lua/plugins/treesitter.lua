-- https://github.com/chrisgrieser/.config/blob/main/nvim/lua/plugin-specs/editing-support/treesitter-textobjects.lua

local function select(textobj)
	return function()
		require("nvim-treesitter-textobjects.select").select_textobject(textobj, "textobjects")
	end
end

return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    branch = 'main',
    build = ":TSUpdate",
    init = function()
        local parser_installed = {
            "python",
            "go",
            "c",
            "css",
            "html",
            "lua",
            "vim",
            "vimdoc",
            "query",
            "markdown_inline",
            "markdown",
            "vue",
            "typescript",
            "javascript",
        }

        vim.defer_fn(function() require("nvim-treesitter").install(parser_installed) end, 300000)
        require("nvim-treesitter").update()

        -- auto-start highlights & indentation
        vim.api.nvim_create_autocmd("FileType", {
            desc = "User: enable treesitter highlighting",
            callback = function(ctx)
                -- highlights
                local hasStarted = pcall(vim.treesitter.start) -- errors for filetypes with no parser

                -- indent
                local noIndent = {}
                if hasStarted and not vim.list_contains(noIndent, ctx.match) then
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = "nvim-treesitter/nvim-treesitter",
    branch = "main", -- needed for nvim-treesitter's `main` branch

    opts = {
      select = {
        lookahead = true,
        -- `true` would even remove line breaks from charwise objects,
        -- thus staying with `false`
        include_surrounding_whitespace = false,
      },
    },
    keys = { }
  },
}

