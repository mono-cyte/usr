local id = "folke/flash.nvim"

vim.pack.add({
	{ src = url(id) },
}
)
local flash = require("flash")

flash.setup({})


vim.keymap.set({ "n", "x", "o" }, "<leader>/", function() flash.jump() end, { desc = "Flash" })
vim.keymap.set({ "n", "x", "o" }, "<leader>?", function() flash.treesitter() end, { desc = "Flash Treesitter" })
-- 在输入d, y 等符号进入等待时, r 可搜跨窗口索跳转, 结合(d,y,w,e,b,0,^,$,j,k,gg,G等motion)执行操作
vim.keymap.set({ "o" }, "<leader>r", function() flash.remote() end, { desc = "Remote Flash" })
-- 在 visual 和 operator-pending 下, 使用R选取相关代码块
vim.keymap.set({ "o", "x" }, "<leader>R", function() flash.treesitter_search() end,
	{ desc = "Treesitter Search" })
vim.keymap.set({ "c" }, "<c-s>", function() flash.toggle() end, { desc = "Toggle Flash Search" })
