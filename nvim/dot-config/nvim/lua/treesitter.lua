-- ~/.config/nvim/lua/treesitter.lua

-- Automatic updates for ".so" parser binaries.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
})

local parsers = {
	"go",
	"python",
	"rust",
	"lua",

	"html",
	"css",
	"javascript",
	"typescript",
	"tsx",

	"json",
	"yaml",
	"toml",
	"markdown",
	"markdown_inline",

	"bash",
	"ini",
	"dockerfile",
	"nix",
	"regex",
	"gitignore",
}

require("nvim-treesitter").install(parsers)

local group = vim.api.nvim_create_augroup("treesitter_setup", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	callback = function(args)
		-- Highlighting
		if not pcall(vim.treesitter.start, args.buf) then
			return
		end

		-- Folding
		vim.wo[0][0].foldmethod = "expr"
		vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"

		-- Indentation
		vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
