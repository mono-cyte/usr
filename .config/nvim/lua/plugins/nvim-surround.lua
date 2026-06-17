local id = "kylechui/nvim-surround"

vim.pack.add({
    { src = url(id), name = "nvim-surround" },
})


require("nvim-surround").setup({})