require("ls.blink")
require("ls.conform")
require("ls.lspsaga")

vim.pack.add({
	{ src = url("neovim/nvim-lspconfig") },
	{ src = url("mason-org/mason.nvim") },
	{ src = url("mason-org/mason-lspconfig.nvim") },
	{ src = url("WhoIsSethDaniel/mason-tool-installer.nvim") },

})

require('mason').setup()
require('mason-lspconfig').setup()
require('mason-tool-installer').setup({
	ensure_installed = {
		"asm_lsp", -- asm
		"clangd",  -- c/cpp
		"serve_d", -- d
		"csharp_ls",
		"rust_analyzer", -- rust
		"zls",     -- zig
		"pyright", --python
		"lua_ls",
		"marksman", -- markdown
		"texlab",  -- latex
		"emmet_ls",
		"html",
		"cssls", -- css, less
		"ts_ls",
		"vtsls",
		"vue_ls",
		"eslint", -- ts/js
		"jsonls",
		"yamlls",
		"lemminx", -- xml
		"gh_actions_ls",
		-- "java_language_server", -- java
		"gradle_ls", -- gradle
	}
})

require("ls.configs.lua_ls")
require("ls.configs.emmylua_ls")
require("ls.configs.pylsp")
require("ls.configs.ts_ls")
require("ls.configs.clangd")
require("ls.configs.serve_d")
require("ls.configs.rust_analyzer")
require("ls.configs.omnisharp")


-- ===============================================
-- ================== Language ===================
-- ===============================================

require("ls.java")