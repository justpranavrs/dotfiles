-- ~/.config/nvim/init.lua

require("config.diagnostics")
require("config.diff")
require("config.keybinds")
require("config.options")
require("config.statusline")

require("plugins")

require("format")
require("git")
require("lint")
require("lsp")
require("snacks-nvim")
require("treesitter")
