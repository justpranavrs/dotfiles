-- ~/.config/nvim/lua/snnacks-nvim/picker.lua

local map = vim.keymap.set

map("n", "<Leader>p", function()
	Snacks.picker.smart()
end, { desc = "Find files" })
map("n", "<Leader>/", function()
	Snacks.picker.grep()
end, { desc = "Find text" })
map("n", "<Leader>fb", function()
	Snacks.picker.buffers()
end, { desc = "Current buffers" })

local function set_picker_hl()
	vim.api.nvim_set_hl(0, "SnacksPickerDir", { link = "Normal" })
end

set_picker_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_picker_hl })

-- @type snacks.Config
return {
	picker = {
		frequency = true,
		cwd_bonus = true,

		sources = {
			smart = { layout = { preset = "sidebar" } },
			grep = { layout = { preset = "sidebar" } },
			buffers = { filter = { cwd = true }, layout = { preset = "vscode" } },
		},

		win = {
			input = {
				bo = { autocomplete = false },
				keys = {
					["<Esc>"] = { "close", mode = { "n", "i" } },
				},
			},
		},
	},
}
