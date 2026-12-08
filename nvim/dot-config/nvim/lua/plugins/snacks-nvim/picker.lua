-- ~/.config/nvim/lua/plugins/snacks-nvim/picker.lua

local map = vim.keymap.set

map("n", "<Leader>p", function()
	Snacks.picker.smart()
end, { desc = "Find files" })
map("n", "<Leader>/", function()
	if vim.bo.filetype ~= "snacks_picker_list" then
		Snacks.picker.grep({
			args = { "--fixed-strings", "--multiline" },
		})
	end
end, { desc = "Find text" })
map("n", "<Leader>fb", function()
	Snacks.picker.buffers()
end, { desc = "Current buffers" })

--- @type snacks.Config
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
				title = "Find Files",
				filter = { cwd = true },
				layout = { layout = { width = 0.35 }, preset = "sidebar" },
			},
			grep = {
				title = "Find text",
				exclude = { ".git", "node_modules", "dist" },
				layout = { preset = "ivy_split" },
			},
			buffers = {
				title = "Recent files",
				filter = { cwd = true },
				layout = { layout = { width = 0.35 }, preset = "sidebar" },
			},
			gh_pr = { layout = { preset = "sidebar" } },
			gh_issue = { layout = { preset = "sidebar" } },
			cliphist = {
				title = "Clipboard",
				layout = { layout = { width = 0.8 } },
			},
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
