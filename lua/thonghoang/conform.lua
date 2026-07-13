require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "isort" },
		javascript = { "prettierd", "prettier", stop_after_first = true },
		typescript = { "eslint" },
		typescriptreact = { "eslint" },
		go = { "goimports", "gofmt" },
	},
	format_on_save = true,
	formatters = {
		eslint = {
			cwd = require("conform.util").root_file({
				"eslint.config.js",
				"eslint.config.mjs",
				"eslint.config.cjs",
				".eslintrc.js",
				".eslintrc.json",
			}),
		},
	},
})

vim.keymap.set("n", "<leader>f", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, { desc = "Format buffer" })
