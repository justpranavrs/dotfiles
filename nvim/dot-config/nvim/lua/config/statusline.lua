-- ~/.config/nvim/lua/config/statusline.lua

local group = vim.api.nvim_create_augroup("statusline", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "DirChanged" }, {
	group = group,
	desc = "Retrieve relative path per buffer",
	callback = function(args)
		local buf = args.buf -- retrieve the current buffer
		local name = vim.api.nvim_buf_get_name(buf) -- get the current file name
		if name == "" then
			return
		end

		local dir = vim.fs.dirname(name) -- get the current directory
		local root = vim.trim(vim.system({
			"git",
			"-C",
			dir,
			"rev-parse",
			"--show-toplevel",
		}, { text = true })
			:wait().stdout) -- check if a directory exists and retrieve the root of repository

		if root ~= "" then -- is a git repository
			vim.b.rel_path = name:sub(#root + 2) -- get the relative path
		else -- is not a git repository
			vim.b.rel_path = vim.fn.fnamemodify(name, ":~")
		end
	end,
})

-- git_branch:rel_path
vim.opt.statusline = "%{get(b:, 'gitsigns_status', '')}:%{get(b:, 'rel_path', '')}"
