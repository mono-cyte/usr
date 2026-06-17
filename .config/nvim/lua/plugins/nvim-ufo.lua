-- plugin for better fold
local id = "kevinhwang91/nvim-ufo"

vim.pack.add({
	{ src = url("kevinhwang91/promise-async") },
	{ src = url(id)},
})

require("ufo").setup({})