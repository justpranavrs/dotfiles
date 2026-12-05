-- ~/.config/nvim/lua/format.lua

vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
})

-- Setup formatters
require("conform").setup({
	formatters_by_ft = {
		go = { "goimports", "gofmt", stop_after_first = true },
		lua = { "stylua", lsp_format = "fallback" },
		python = { "ruff_format" },
		rust = { "rustfmt", lsp_format = "fallback" },

		css = { "prettierd", "prettier", stop_after_first = true },
		html = { "prettierd", "prettier", stop_after_first = true },
		javascript = { "prettierd", "prettier", stop_after_first = true },
		javascriptreact = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "prettierd", "prettier", stop_after_first = true },
		typescriptreact = { "prettierd", "prettier", stop_after_first = true },

		dockerfile = { "dockerfmt" },
		json = { "prettierd", "prettier", stop_after_first = true },
		jsonc = { "prettierd", "prettier", stop_after_first = true },
		markdown = { "prettierd", "prettier", stop_after_first = true },
		nix = { "nixfmt" },
		sh = { "shfmt" },
		toml = { "taplo" },
		yaml = { "prettierd", "prettier", stop_after_first = true },

		conf = { "trim_whitespace", "trim_newlines" },
		dosini = { "trim_whitespace", "trim_newlines" },
		gitignore = { "trim_whitespace", "trim_newlines" },
	},
	format_on_save = {
		lsp_format = "fallback",
		timeout_ms = 500,
	},
})

vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
