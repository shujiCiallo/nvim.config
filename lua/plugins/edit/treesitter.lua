return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		local langs = {
			"c", "cpp", "python", "lua",
			"bash", "json", "yaml", "markdown",
		}

		-- Install in the background. Never block buffer opening on this.
		pcall(function()
			require("nvim-treesitter").install(langs)
		end)

		-- Only start highlighting when the parser is actually available.
		-- Otherwise nvim throws "Parser could not be created" on every file.
		vim.api.nvim_create_autocmd("FileType", {
			pattern = langs,
			callback = function(args)
				local lang = args.match
				local available = pcall(vim.treesitter.language.add, lang)
				if available then
					pcall(vim.treesitter.start, args.buf, lang)
					vim.bo[args.buf].indentexpr = "v:lua:require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
