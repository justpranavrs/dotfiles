-- ~/.config/nvim/lua/plugins/clipboard.lua

vim.keymap.set("n", "<Leader>ch", function()
	Snacks.picker.cliphist()
end)
