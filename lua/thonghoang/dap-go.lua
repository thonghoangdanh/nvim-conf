local dap, dapui = require("dap"), require("dapui")
local dapgo = require("dap-go")
dapui.setup()
dapgo.setup({
	-- delve configurations
	delve = {
		path = "dlv",
		initialize_timeout_sec = 20,
		port = "${port}",
		args = {},
		build_flags = { "-tags=ittest" },
		detached = vim.fn.has("win32") == 0,
		cwd = nil,
	},
})

dap.listeners.before.attach.dapui_config = function()
	dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
	dapui.open()
end

-- Include everything after this

vim.keymap.set("n", "<leader>gt", function()
	require("dap-go").debug_test()
end)
vim.keymap.set("n", "<Leader>db", "<cmd>DapToggleBreakpoint<cr>")

vim.keymap.set("n", "<Leader>w", function()
	dapui.open()
end)
vim.keymap.set("n", "<Leader>W", function()
	dapui.close()
end)
