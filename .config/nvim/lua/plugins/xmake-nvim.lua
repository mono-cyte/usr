local id = "Mythos-404/xmake.nvim"

vim.pack.add({
	{ src = url("nvim-lualine/lualine.nvim") },
	{ src = url(id), name = "xmake.nvim" },
})

require("xmake").setup()

-- 配置 lualine 以显示 xmake 信息
local xmake_component = {
	function()
		if not vim.g.loaded_xmake then
			return ""
		end
		local Info = require("xmake.info")
		if Info.mode.current == "" then
			return ""
		end
		if Info.target.current == "" then
			return "Xmake: Not Select Target"
		end
		return ("%s(%s)"):format(Info.target.current, Info.mode.current)
	end,
	cond = function()
		return vim.o.columns > 100
	end,
}

-- 将组件添加到 lualine
require("lualine").setup({
	sections = {
		lualine_y = {
			xmake_component,
		},
	},
})