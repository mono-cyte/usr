local id = "oclay1st/maven.nvim"

vim.pack.add({
	{ src = url("MunifTanjim/nui.nvim") },
	{ src = url(id)},
})

require("maven").setup({
	maven_executable = "mvnw",
	project_scanner_depth = 16,
})