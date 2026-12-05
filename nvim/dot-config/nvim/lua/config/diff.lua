-- ~/.config/nvim/lua/config/diff.lua

-- Set the "diff" colors from "vimdiff".
local function set_diff_hl()
	vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#1c3329" })
	vim.api.nvim_set_hl(0, "DiffChange", { bg = "#1d283a" })
	vim.api.nvim_set_hl(0, "DiffText", { bg = "#2d4469", bold = true })
	vim.api.nvim_set_hl(0, "DiffDelete", { fg = "#5c3338", bg = "#2b1a1d" })
end

-- ":colorscheme" command cannot override "diff" colors.
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("custom_diff_hl", { clear = true }),
	callback = set_diff_hl,
})

-- Call the function initially at startup.
set_diff_hl()

-- Replace "----" in deleted lines
vim.opt.fillchars:append({ diff = " " })

-- Use Algorithm "histogram" matching my "git" config.
vim.opt.diffopt:append({ "internal", "algorithm:histogram" })
