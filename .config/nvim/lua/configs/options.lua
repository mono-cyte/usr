-- vim.opt.clipboard = "unnamedplus" -- 系统剪切板
vim.opt.mouse = "a"
vim.opt.number = true -- 行号
vim.opt.cursorline = true -- 高亮光标所在行
vim.opt.colorcolumn = "160" -- 高亮对应列, 提示行字符过长
vim.opt.expandtab = false -- 以 空格 替代 tab
vim.opt.tabstop = 4 -- 渲染 tab 长度
vim.opt.shiftwidth = 4 -- 自动缩进长度
vim.opt.autoread = true -- 自动重载(当外部修改时)

vim.opt.splitbelow = true -- 水平分割窗口的默认位置
vim.opt.splitright = true -- 垂直分割窗口的默认位置

vim.opt.ignorecase = true -- 仅小写时, 不匹配大小写
vim.opt.smartcase = true -- 有大写时, 匹配大小写

vim.opt.hlsearch = true -- 高亮搜索内容

vim.opt.showmode = false -- 关闭自带的模式显示, 插件提供重复功能

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"
vim.opt.fileformat = "unix"

vim.opt.foldcolumn = "1" -- '0' is not bad
vim.opt.foldlevel = 99 -- Folds with level <= foldlevel will be opened
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

vim.opt.jumpoptions = "stack" -- jump 行为


-- 设置上下保留 10 行空间
vim.opt.scrolloff = 8
--
-- -- 设置左右保留 5 列空间
vim.opt.sidescrolloff = 5