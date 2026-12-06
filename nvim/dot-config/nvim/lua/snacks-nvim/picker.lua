-- ~/.config/nvim/lua/snnacks-nvim/picker.lua

local map = vim.keymap.set

map("n", "<Leader>p", function()
	Snacks.picker.smart()
end, { desc = "Find files" })
map("n", "<Leader>/", function()
	if vim.bo.filetype ~= "snacks_picker_list" then
		Snacks.picker.grep()
	end
end, { desc = "Find text" })
map("n", "<Leader>ff", function()
	Snacks.picker.buffers()
end, { desc = "Current buffers" })

local function set_picker_hl()
	vim.api.nvim_set_hl(0, "SnacksPickerDir", { link = "Normal" })
end

local group = vim.api.nvim_create_augroup("snacks_picker", { clear = true })

set_picker_hl()
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_picker_hl })

-- @type snacks.Config
return {
	picker = {
		frequency = true,
		cwd_bonus = true,

		sources = {
			keymaps = {
				layout = { layout = { width = 0.8 }, preset = "vscode" },
			},
			explorer = {
				exclude = { ".git", "node_modules", "dist" },
				hidden = true,
			},
			smart = {
				layout = { layout = { width = 0.35 }, preset = "sidebar" },
			},
			grep = {
				exclude = { ".git", "node_modules", "dist" },
				layout = { preset = "ivy_split" },
			},
			buffers = {
				filter = { cwd = true },
				layout = { layout = { width = 0.35 }, preset = "sidebar" },
			},
			gh_pr = { layout = { preset = "sidebar" } },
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
