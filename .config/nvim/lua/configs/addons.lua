local function enable_vim_runtime()
	local clients = vim.lsp.get_clients({ bufnr = vim.api.nvim_get_current_buf() })
	for _, client in pairs(clients) do
		table.insert(client.config.settings.Lua.workspace.library, vim.env.VIMRUNTIME)
	end
end

vim.api.nvim_create_user_command("EnableVIMRuntime", enable_vim_runtime, {})
