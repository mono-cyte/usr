-- 快速退出 insert 模式: jj
vim.keymap.set("i", "jj", "<Esc>", { noremap = true, silent = true })
-- leader: 空格
vim.g.mapleader = " "
-- 保存文件: 空格+w
vim.keymap.set("n", "<Leader>w", ":w<CR>", { desc = "Save file" })




-- 详情参考: tab-page-commands
-- tab切换
vim.keymap.set("n", "<A-,>", ":tabprevious<CR>", { desc = "Previous tab" })
vim.keymap.set("n", "<A-.>", ":tabnext<CR>", { desc = "Next tab" })
-- tab关闭
vim.keymap.set("n", "<A-c>", ":tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<A-o>", ":tabonly<CR>", { desc = "Close other tabs" })

-- tab新建
vim.keymap.set("n", "<A-n>", ":tabnew<CR>", {desc="New tab"})
-- tab新建基于当前 buffer
vim.keymap.set("n", "<A-s>", ":tab split<CR>", {desc="Split into new tab"})

-- tab跳转
vim.keymap.set("n", "<A-0>", ":tablast<CR>", {desc="Switch to last tab" })

for i = 1, 9 do
	vim.keymap.set("n", "<A-" .. i .. ">", ":tabnext " .. i .. "<CR>", {desc="Switch to tab: " .. i })
end


-- 自定义命令
vim.api.nvim_create_user_command("MyCommand", function()
	print(vim.inspect(vim.pack.get()))
end, {})
