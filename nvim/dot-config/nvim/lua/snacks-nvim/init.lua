-- ~/.config/nvim/lua/snacks-nvim/init.lua

vim.pack.add({
	{ src = "https://github.com/folke/snacks.nvim" },
})

require("snacks").setup(
	vim.tbl_deep_extend(
		"error",
		{},
		require("snacks-nvim.dashboard"),
		require("snacks-nvim.explorer"),
		require("snacks-nvim.lazygit"),
		require("snacks-nvim.picker"),
		require("snacks-nvim.terminal")
	)
)
