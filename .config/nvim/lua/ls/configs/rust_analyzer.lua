
-- 由 rustup 安装
vim.lsp.config('rust_analyzer', {
	settings = {
		rust_analyzer = {
			cargo = {
				allFeatures = true,
			},
			inlayHints = {
				bindingModeHints = { enable = false },
				chainingHints = { enable = true },
				closingBraceHints = { enable = true, minLines = 25 },
				closureReturnTypeHints = { enable = true },
				lifetimeElisionHints = { enable = "never" },
				maxLength = 25,
				parameterHints = { enable = true },
				reborrowHints = { enable = "never" },
				renderColons = true,
				typeHints = { enable = true, hideClosureInitialization = false, hideNamedConstructor = false },
			},
		},
	},
})
