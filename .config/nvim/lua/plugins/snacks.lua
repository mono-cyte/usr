local id = "folke/snacks.nvim"

vim.pack.add({
	{ src = url(id)},
})

require("snacks").setup({
	-- ui
	animate = {
		enabled = true,
		duration = 1, -- ms per step
		easing = "linear",
		fps = 120, -- frames per second. Global setting for all animations
	},
	scroll = { enabled = true },
	layout = { enabled = false },
	dashboard = { enabled = false },
	zen = { enable = false },
	statuscolumn = { enabled = true },

	terminal = { enabled = true },

	-- performance
	bigfile = { enabled = false },
	quickfile = { enabled = true },

	-- optimized native
	input = { enabled = true },
	notifier = { enabled = true },

	-- coding

	words = { enabled = true },
	scope = { enabled = true },
	rename = { enabled = true },
	indent = {
		enabled = true,
		only_scope = true, -- only show indent guides of the scope
		only_current = true, -- only show indent guides in the current window
	},
	toggle = { enabled = true },

	-- git

	git = { enabled = true },
	gitbrowse = { enabled = true },
	lazygit = { enabled = true },

	picker = { enabled = true },
	explorer = { enabled = false },
}
)


-- ============================================
-- snacks.nvim Keymaps
-- ============================================

-- Notifications
vim.keymap.set("n", "<leader>un", function()
	require("snacks").picker.notifications()
end, { desc = "Notification History" })

-- File Explorer
vim.keymap.set("n", "<leader>uf", function()
	require("snacks").explorer()
end, { desc = "File Explorer" })
vim.keymap.set("n", "<F2>", function()
	require("snacks").explorer()
end, { desc = "File Explorer" })

-- Terminal
vim.keymap.set("n", "<leader>t", function()
	require("snacks").terminal.toggle()
end, { desc = "Toggle Terminal" })

-- ============================================
-- Picker
-- ============================================
vim.keymap.set("n", "<leader>ff", function()
	require("snacks").picker.smart()
end, { desc = "Smart Find Files" })

vim.keymap.set("n", "<leader>fr", function()
	require("snacks").picker.recent()
end, { desc = "Recent Files" })

vim.keymap.set("n", "<leader>fF", function()
	require("snacks").picker.files()
end, { desc = "Find Files" })

vim.keymap.set("n", "<leader>fB", function()
	require("snacks").picker.grep_buffers()
end, { desc = "Grep Open Buffers" })

vim.keymap.set("n", "<leader>fb", function()
	require("snacks").picker.buffers()
end, { desc = "Buffers" })

vim.keymap.set("n", "<leader>fg", function()
	require("snacks").picker.grep()
end, { desc = "Grep" })

vim.keymap.set("n", "<leader>:", function()
	require("snacks").picker.command_history()
end, { desc = "Command History" })

vim.keymap.set("n", "<leader>fp", function()
	require("snacks").picker.projects()
end, { desc = "Projects" })

vim.keymap.set("n", "<leader>fl", function()
	require("snacks").picker.lines()
end, { desc = "Buffer Lines" })

vim.keymap.set({ "n", "x" }, "<leader>fw", function()
	require("snacks").picker.grep_word()
end, { desc = "Grep Word" })

vim.keymap.set("n", "<leader>fc", function()
	require("snacks").picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find Config File" })

vim.keymap.set("n", "<leader>fd", function()
	require("snacks").picker.diagnostics()
end, { desc = "Diagnostics" })

vim.keymap.set("n", "<leader>fD", function()
	require("snacks").picker.diagnostics_buffer()
end, { desc = "Buffer Diagnostics" })

vim.keymap.set("n", "<leader>fh", function()
	require("snacks").picker.help()
end, { desc = "Help Pages" })

vim.keymap.set("n", "<leader>fH", function()
	require("snacks").picker.highlights()
end, { desc = "Highlights" })

vim.keymap.set("n", "<leader>fG", function()
	require("snacks").picker.git_files()
end, { desc = "Find Git Files" })

-- ============================================
-- Git
-- ============================================
vim.keymap.set({ "n", "v" }, "<leader>GB", function()
	require("snacks").gitbrowse()
end, { desc = "Git Browse" })

vim.keymap.set("n", "<leader>Gb", function()
	require("snacks").picker.git_branches()
end, { desc = "Git Branches" })

vim.keymap.set("n", "<leader>Gl", function()
	require("snacks").picker.git_log()
end, { desc = "Git Log" })

vim.keymap.set("n", "<leader>GL", function()
	require("snacks").picker.git_log_line()
end, { desc = "Git Log Line" })

vim.keymap.set("n", "<leader>Gs", function()
	require("snacks").picker.git_status()
end, { desc = "Git Status" })

vim.keymap.set("n", "<leader>GS", function()
	require("snacks").picker.git_stash()
end, { desc = "Git Stash" })

vim.keymap.set("n", "<leader>Gd", function()
	require("snacks").picker.git_diff()
end, { desc = "Git Diff (Hunks)" })

vim.keymap.set("n", "<leader>Gf", function()
	require("snacks").picker.git_log_file()
end, { desc = "Git Log File" })

vim.keymap.set("n", "<leader>`", function()
	require("snacks").terminal()
end, { desc = "Toggle Terminal" })

-- ============================================
-- LSP & Code Navigation
-- ============================================
vim.keymap.set({ "n", "t" }, "]]", function()
	require("snacks").words.jump(vim.v.count1)
end, { desc = "Next Reference" })

vim.keymap.set({ "n", "t" }, "[[", function()
	require("snacks").words.jump(-vim.v.count1)
end, { desc = "Prev Reference" })

vim.keymap.set("n", "<leader>ls", function()
	require("snacks").picker.lsp_symbols()
end, { desc = "LSP Symbols" })

vim.keymap.set("n", "<leader>lS", function()
	require("snacks").picker.lsp_workspace_symbols()
end, { desc = "LSP Workspace Symbols" })
