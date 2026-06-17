

vim.lsp.config('lua_ls', {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = {
				globals = { "vim" },
			},
			hint = { enable = true },
		},
	},
	-- 条件加载 nvim 工作区环境 (当文件在nvim配置目录下)

	on_attach = function(client, bufnr)
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false

		local current_file = vim.api.nvim_buf_get_name(bufnr)
		local config_dir = vim.fn.stdpath("config")
		local is_config = string.sub(current_file, 1, #config_dir) == config_dir

		local runtime_dirs = vim.opt.runtimepath:get()
		local is_runtime = false
		for _, p in ipairs(runtime_dirs) do
			if string.sub(current_file, 1, #p) == p then
				is_runtime = true
				break
			end
		end

		if is_config or is_runtime then
			client.config.settings.Lua.workspace = {
				library = { vim.env.VIMRUNTIME },
			}
		end
	end,

	-- capabilities 常见功能配置, 其它 ls 按需使用
	--apabilities = { textDocument = { foldingRange = {
	--   dynamicRegistration = false,
	--   lineFoldingOnly = true,
	-- } },
})
