-- ~/.config/nvim/lua/plugins/snacks-nvim/git.lua

-- Open file explorer
vim.keymap.set("n", "<Leader>gg", function()
	Snacks.lazygit()
end, { desc = "Launch lazygit", silent = true })

-- @type snacks.Config
return {
	lazygit = {
		configure = false,
	},
}
