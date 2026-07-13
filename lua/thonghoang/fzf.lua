local file_options = {
	"--cycle",
	[[--bind='ctrl-d:preview-page-down']],
	[[--bind='ctrl-u:preview-page-up']],
	[[--preview='bat --style=numbers --color=always {1}']],
	[[--preview-border='none']],
}

-- We use a conditional shell check inside the reload bind:
-- If {q} is empty, we pipe nothing. Otherwise, we run ripgrep.
local grep_opts = {
	"--ansi",
	"--disabled",
	[[--delimiter ':' ]],
	[[--preview 'bat --style=numbers --color=always --highlight-line {2} {1}']],
	[[--preview-border='none']],
	[[--bind "change:reload:[ -z {q} ] && true || rg --column --line-number --no-heading --color=always --smart-case {q} || true" ]],
}

-- Helper function to handle the boilerplate of creating the fzf floating window
local function create_fzf_window()
	local tempname = vim.fn.tempname()

	local listed = false
	local scratch = true
	local term_bufnr = vim.api.nvim_create_buf(listed, scratch)
	local term_winnr = vim.api.nvim_open_win(term_bufnr, true, {
		relative = "editor",
		row = vim.o.lines - 1,
		col = 0,
		width = vim.o.columns,
		height = math.floor(vim.o.lines / 2),
		border = "rounded",
		title = "",
	})

	return tempname, term_winnr
end

-- Helper to handle window closure and opening the selected file
local function handle_fzf_exit(term_winnr, tempname, is_grep)
	return function()
		vim.api.nvim_win_close(term_winnr, true)
		local temp_content = vim.fn.readfile(tempname)

		if #temp_content > 0 and temp_content[1] ~= "" then
			if is_grep then
				-- ripgrep output looks like: "path/to/file.txt:line:col:text"
				-- We split it to extract the filename and line number
				local parts = vim.split(temp_content[1], ":")
				local filename = parts[1]
				local line_num = parts[2]

				if filename then
					vim.cmd("edit " .. filename)
					if line_num then
						vim.api.nvim_win_set_cursor(0, { tonumber(line_num), 0 })
					end
				end
			else
				vim.cmd("edit " .. temp_content[1])
			end
		end

		vim.fn.delete(tempname)
	end
end

-- Find Files function
function fzf_files()
	local tempname, term_winnr = create_fzf_window()
	local cmd = ("fd | fzf %s > %s"):format(table.concat(file_options, " "), tempname)

	vim.fn.jobstart(cmd, {
		term = true,
		on_exit = handle_fzf_exit(term_winnr, tempname, false),
	})
	vim.cmd("startinsert")
end

-- Live Grep function
function fzf_live_grep()
	local tempname, term_winnr = create_fzf_window()

	local all_opts = table.concat(grep_opts, " ")

	-- Start with an empty initial command so the window opens completely blank
	local cmd = ("true | fzf %s > %s"):format(all_opts, tempname)

	vim.fn.jobstart(cmd, {
		term = true,
		on_exit = handle_fzf_exit(term_winnr, tempname, true),
	})
	vim.cmd("startinsert")
end

-- Keymaps
vim.keymap.set("n", "<leader><leader>", "<cmd>lua fzf_files()<cr>", { silent = true, desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>lua fzf_live_grep()<cr>", { silent = true, desc = "Live grep" })
