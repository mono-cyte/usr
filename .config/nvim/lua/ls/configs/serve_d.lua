
-- 确保 DCD 已安装

vim.lsp.config('serve_d', {
	root_markers = { "dub.json", "dub.sdl", "xmake.lua", ".git" },
	settings = {
		dub = {
			buildTypes = { "debug", "release", "unittest" },
			defaultBuilidType = "debug",
		},
		enableSDLLinting = true,
		enableDubLinting = true,
	},
})
