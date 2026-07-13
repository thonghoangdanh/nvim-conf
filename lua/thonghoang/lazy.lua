-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup Lazy
require("lazy").setup({
	{
		"williamboman/mason.nvim",
		lazy = false, -- always load (needs to run early)
		priority = 1000,
		config = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},

	-- ── Bridge between Mason and nvim-lspconfig ───────────────────────
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("mason-lspconfig").setup({
				automatic_installation = true,
			})
		end,
	},

	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("thonghoang.treesitter")
		end,
	},

	{
		"VonHeikemen/lsp-zero.nvim",
		requires = {
			-- LSP support
			{ "neovim/nvim-lspconfig" },
			{ "williamboman/mason.nvim" },
			{ "williamboman/mason-lspconfig.nvim" },
		},
	},

	{
		"neovim/nvim-lspconfig",
	},

	{
		"nvim-lualine/lualine.nvim",
	},

	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
	},

	{
		"saghen/blink.cmp",
		dependencies = { "rafamadriz/friendly-snippets" },
		version = "1.*",
		opts = {
			keymap = {
				preset = "enter",
			},
			appearance = {
				nerd_font_variant = "mono",
			},
			completion = {
				documentation = { auto_show = false },
			},
			sources = {
				default = { "lsp", "path", "buffer", "snippets" },
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
		opts_extend = { "sources.default" },
	},

	{
		"utilyre/barbecue.nvim",
		name = "barbecue",
		version = "*",
		dependencies = {
			"SmiteshP/nvim-navic",
		},
		config = function()
			require("barbecue").setup({
				show_modified = true,
			})
		end,
	},

	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },

	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"theHamsta/nvim-dap-virtual-text",
		},
		keys = {
			{ "<leader>dt", "<cmd>:require('dapui').toggle<cr>" },
			{ "<leader>db", "<cmd>DapToggleBreakpoint<cr>" },
			{ "<leader>dc", "<cmd>DapContinue<cr>" },
		},
		config = function()
			require("nvim-dap-virtual-text").setup()
		end,
	},
	{ "rcarriga/nvim-dap-ui", dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" } },
	{
		"leoluz/nvim-dap-go",
	},

	{
		"stevearc/conform.nvim",
		opts = {},
	},
	{
		"f-person/git-blame.nvim",
		-- load the plugin at startup
		event = "VeryLazy",
		-- Because of the keys part, you will be lazy loading this plugin.
		-- The plugin will only load once one of the keys is used.
		-- If you want to load the plugin at startup, add something like event = "VeryLazy",
		-- or lazy = false. One of both options will work.
		opts = {
			enabled = true, -- if you want to enable the plugin
			message_template = " <author> - <date> ", -- template for the blame message, check the Message template section for more options
			date_format = "%m/%d/%Y", -- template for the date, check Date format section for more options
			virtual_text_column = 1, -- virtual text start column, check Start virtual text at column section for more options
		},
	},

	{
		"tpope/vim-fugitive",
		cmd = { "Git", "G" },
	},
	{
		"vhyrro/luarocks.nvim",
		priority = 1000, -- Load this first
		config = true,
	},
	-- The core image rendering plugin
	{
		"3rd/image.nvim",
		dependencies = { "vhyrro/luarocks.nvim" },
		config = function()
			require("image").setup({
				backend = "kitty", -- Tells the plugin to use Kitty's native protocol
				integrations = {
					markdown = {
						enabled = true,
						clear_in_insert_mode = false,
						download_remote_images = true, -- Automatically grabs images from URLs
						only_render_image_at_cursor = false,
					},
					neorg = {
						enabled = true,
					},
				},
				max_width = 100,
				max_height = 12,
				max_width_window_percentage = nil,
				max_height_window_percentage = 50,
				window_overlap_clear_enabled = true, -- Automatically hides images when a popup overlaps them
			})
		end,
	},
}, {
	install = {},
	checker = { enabled = true, notify = false },
	change_detection = { notify = false }, -- Avoid notification spam
})
