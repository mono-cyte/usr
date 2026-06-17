local id = "mikavilpas/yazi.nvim"

vim.pack.add({
	{ src = url("nvim-lua/plenary.nvim") },
	{ src = url(id), name = "yazi.nvim" },
})

vim.g.loaded_netrwPlugin = 1

require("yazi").setup({
	open_for_directories = false,
	keymaps = {
		show_help = "<f1>",
	},
})

-- 键映射
vim.keymap.set({ "n", "v" }, "<leader>-", "<cmd>Yazi<cr>", { desc = "Open yazi at the current file" })
vim.keymap.set("n", "<leader>cw", "<cmd>Yazi cwd<cr>", { desc = "Open the file manager in nvim's working directory" })
vim.keymap.set("n", "<c-up>", "<cmd>Yazi toggle<cr>", { desc = "Resume the last yazi session" })