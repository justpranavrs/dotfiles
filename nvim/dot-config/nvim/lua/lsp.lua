-- ~/.config/nvim/lua/lsp.lua

vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
})

-- Enable LSPs
-- https://github.com/neovim/nvim-lspconfig
vim.lsp.enable({ "gopls", "lua_ls", "rust_analyzer", "tsc" })

-- Get automatic completion suggestions from LSP without hitting keybinds.
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
	desc = "LSP automatic completion without hitting keybinds",
})

local map = vim.keymap.set

-- Expand the LSP diagnostic
map("n", "<Leader>d", vim.diagnostic.open_float, {
	desc = "Expand the LSP diagnostic",
	silent = true,
})

-- Autocompletion
map("i", "<Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-n>" or "<Tab>"
end, { desc = "Next completion item", expr = true })

map("i", "<S-Tab>", function()
	return vim.fn.pumvisible() == 1 and "<C-p>" or "<S-Tab>"
end, { desc = "Previous completion item", expr = true })
