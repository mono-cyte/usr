local id = "lewis6991/gitsigns.nvim"

vim.pack.add({
    { src = url(id)},
})

require("gitsigns").setup({})
