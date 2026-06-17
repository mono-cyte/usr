local id = "stevearc/overseer.nvim"

vim.pack.add({
	{ src = url(id)},
})

require("overseer").setup({})	
