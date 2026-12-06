-- ~/.config/nvim/lua/plugins.lua
--
-- Plugins using Neovim's built-in plugin manager.

vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" }, -- formatter
	{ src = "https://github.com/lewis6991/gitsigns.nvim" }, -- git
	{ src = "https://github.com/mfussenegger/nvim-lint" }, -- linter
	{ src = "https://github.com/neovim/nvim-lspconfig" }, -- lsp
	{ src = "https://github.com/folke/snacks.nvim" }, -- snacks
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" }, -- treesitter
})
