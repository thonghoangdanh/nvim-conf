local parsers = {
  "go",
  "python",
  "typescript",
  "tsx",
  "vue",
}

local installed = require("nvim-treesitter").get_installed()
local to_install = vim.tbl_filter(function(parser)
  return not vim.tbl_contains(installed, parser)
end, parsers)

if #to_install > 0 then
  require("nvim-treesitter").install(to_install)
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "go", "python", "typescript", "typescriptreact", "vue" },
  callback = function()
    vim.treesitter.start()
  end,
})
