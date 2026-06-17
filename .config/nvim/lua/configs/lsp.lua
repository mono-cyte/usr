vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
	callback = function(event)
		-- obtain client
		local bufnr = event.buf
		local client = vim.lsp.get_client_by_id(event.data.client_id)


		vim.diagnostic.config({
			update_in_insert = true, -- insert实时更新
			virtual_text = true, -- 语法提示: 文字
			virtual_lines = false, --提示
			underline = true,
			signs = true, --
		})
	end,
})

local function toggle_inlay_hint()
	local bufnr = vim.api.nvim_get_current_buf()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
end

local inlay_hint_desc = "Toggle LSP inlay hints for the current buffer"

vim.api.nvim_create_user_command("ToggleInlayHints", function()
	toggle_inlay_hint()
end, { desc = inlay_hint_desc })
vim.keymap.set({ "n" }, "<leader>lt", function()
	toggle_inlay_hint()
end, { desc = inlay_hint_desc })

vim.api.nvim_create_user_command("LspFormatter", function()
	print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))
end, { desc = "Show Formatter Info" })

-- 默认:
-- 活补全: insert模式下 ctrl-x +trl-o
-- 跳转到定义: cr-], ctrl-w+],ctrl-w+}
-- 格式化: gq
-- 显示文档: shift-k
-- 打开诊断浮窗: ctrl-w + ctrl-d
