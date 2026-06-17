-- lsp 扩展功能主体


local id = "nvimdev/lspsaga.nvim"
vim.pack.add({
	{ src = url(id) },
})

require("lspsaga").setup({
	lightbulb = {
		sign = false, -- 左侧状态栏显示图标, 导致文本跳动
	},
	finder = {
		keys = {
			toggle_or_open = "<CR>",
		},
	},
})

vim.keymap.set({ "n" }, "<leader>lr", "<cmd>Lspsaga rename<cr>", {desc = "Lspsaga: Rename" }) -- 重命名符号
vim.keymap.set({ "n" }, "<leader>lc", "<cmd>Lspsaga code_action<cr>", {desc = "Lspsaga: Code Action" }) -- 可用的代码修复
vim.keymap.set({ "n" }, "<leader>ld", "<cmd>Lspsaga goto_definition<cr>", {desc = "Lspsaga: Goto Definition" }) -- 转到定义
vim.keymap.set({ "n" }, "<leader>lh", "<cmd>Lspsaga hover_doc<cr>", {desc = "Lspsaga: Hover Doc" }) -- 文档
vim.keymap.set({ "n" }, "<leader>lR", "<cmd>Lspsaga finder<cr>", {desc = "Lspsaga: Finder" }) -- 打开引用窗口
vim.keymap.set({ "n" }, "<leader>ln", "<cmd>Lspsaga diagnostic_jump_next<cr>", {desc = "Lspsaga: Next Diagnostic" }) -- 跳转到上一个错误
vim.keymap.set({ "n" }, "<leader>lp", "<cmd>Lspsaga diagnostic_jump_prev<cr>", {desc = "Lspsaga: Prev Diagnostic" }) -- 跳转到下一个错误
vim.keymap.set({ "n" }, "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, { desc = "Format buffer" })        -- 格式化代码
