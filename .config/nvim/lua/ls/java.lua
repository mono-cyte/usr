vim.pack.add({
	{
		src = url("JavaHello/spring-boot.nvim"),
		version = "218c0c26c14d99feca778e4d13f5ec3e8b1b60f0",
	},
	{ src = url("MunifTanjim/nui.nvim") },
	{ src = url("mfussenegger/nvim-dap") },
	{ src = url("nvim-java/nvim-java") },
})

require("java").setup()
vim.lsp.enable("jdtls")
