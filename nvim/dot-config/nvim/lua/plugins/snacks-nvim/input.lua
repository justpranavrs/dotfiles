-- ~/.config/nvim/lua/plugins/snacks-nvim/input.lua

--- @type snacks.Config
return {
	input = {
		win = {
			bo = { autocomplete = false },
			keys = {
				["<Esc>"] = { "close", mode = { "n", "i" } },
				n_esc = false,
				i_esc = false,
			},
		},
	},
}
