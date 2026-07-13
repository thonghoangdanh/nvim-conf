local highlight = {
	"Magenta",
}

local hooks = require("ibl.hooks")

-- Create the highlight groups using Catppuccin Mocha hex colors
hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
	vim.api.nvim_set_hl(0, "Magenta", { fg = "#f5c2e7" })
end)

require("ibl").setup({
	scope = {
		char = "·",
		highlight = highlight,
		show_start = false,
		show_end = false,
	},
	indent = {
		char = "·",
	},
})

hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)
