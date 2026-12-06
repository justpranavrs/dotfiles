-- ~/.config/nvim/lua/snacks-nvim/init.lua

require("snacks").setup(
	vim.tbl_deep_extend(
		"error",
		{},
		require("snacks-nvim.dashboard"),
		require("snacks-nvim.explorer"),
		require("snacks-nvim.gh"),
		require("snacks-nvim.lazygit"),
		require("snacks-nvim.notifier"),
		require("snacks-nvim.picker"),
		require("snacks-nvim.terminal")
	)
)

-- Setup lazydocker using Snacks.terminal().
require("snacks-nvim.lazydocker")

-- Keybinds Picker
vim.keymap.set("n", "<Leader>fk", function()
	Snacks.picker.keymaps()
end, { desc = "Keymaps" })
