local id = "folke/which-key.nvim"

vim.pack.add({
	{ src = url(id), name = "which-key.nvim" },
})

local wk = require("which-key")

wk.setup({
	preset = "helix",
	layout = {
		height = { min = 4, max = 40 },
		width = { min = 20, max = 70 },
		spacing = 1,
		align = "left",
	},
})

wk.add({
	{ "<leader>f", group = "Find" },
	{ "<leader>l", group = "LSP" },
	{ "<leader>u", group = "Utils" },
	{ "<leader>c", group = "Comment" },
	{ "<leader>d", group = "Debug" },
	{ "<leader>M", group = "Multi-Cursors" },
	{ "<leader>G", group = "Git" },
})

vim.keymap.set({ "n", "i", "v", "c" }, "<leader>u?", function() wk.show({ global = false }) end, { desc = "Buffer Local Keymaps (which-key)" })