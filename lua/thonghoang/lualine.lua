vim.g.gitblame_display_virtual_text = 0 -- Disable virtual text

local git_blame = require("gitblame")

local custom_theme = {
	normal = {
		a = { bg = "#f5c2e7", fg = "#1e1e1e" },
		b = { bg = "#1e1e1e", fg = "#a6adc8" },
		c = { bg = "#1e1e1e", fg = "#bac2de" },
		z = { bg = "#1e1e1e", fg = "#f5c2e7" },
	},
	visual = {
		a = { bg = "#89b4fa", fg = "#1e1e1e" },
		b = { bg = "#1e1e1e", fg = "#a6adc8" },
		c = { bg = "#1e1e1e", fg = "#bac2de" },
		z = { bg = "#1e1e1e", fg = "#f5c2e7" },
	},
	insert = {
		a = { bg = "#a6e3a1", fg = "#45475a" },
		b = { bg = "#1e1e1e", fg = "#a6adc8" },
		c = { bg = "#1e1e1e", fg = "#bac2de" },
		z = { bg = "#1e1e1e", fg = "#f5c2e7" },
	},
}
require("lualine").setup({
	options = {
		theme = custom_theme,
		icons_enabled = true,
		section_separators = { left = "", right = "" },
		component_separators = { left = " ", right = " " },
		always_divide_middle = true,
		always_show_tabline = true,
		globalstatus = true,
		refresh = {
			statusline = 1000,
			tabline = 1000,
			winbar = 1000,
			refresh_time = 16, -- ~60fps
			events = {
				"WinEnter",
				"BufEnter",
				"BufWritePost",
				"SessionLoadPost",
				"FileChangedShellPost",
				"VimResized",
				"Filetype",
				"CursorMoved",
				"CursorMovedI",
				"ModeChanged",
			},
		},
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "diagnostics" },
		lualine_c = {},
		lualine_x = { { git_blame.get_current_blame_text, cond = git_blame.is_blame_text_available } },
		lualine_y = { "lsp_status" },
		lualine_z = { "location" },
	},
	tabline = {},
	winbar = {},
	inactive_winbar = {},
	extensions = {},
})
