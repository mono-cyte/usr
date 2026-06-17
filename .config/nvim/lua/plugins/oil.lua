local id = "stevearc/oil.nvim"

vim.pack.add({
	{ src = url("nvim-mini/mini.icons") },
	{ src = url(id)},
	{ src = url("refractalize/oil-git-status.nvim") },
	{ src = url("benomahony/oil-git.nvim") },
	{ src = url("JezerM/oil-lsp-diagnostics.nvim") },
})

require("oil").setup({
	default_file_explorer = true,
	columns = {
		"icon",
	},
	win_options = {
		signcolumn = "yes:2",
	},
	view_options = {
		show_hidden = true,
	},
	is_hidden_file = function(name, bufnr)
		return name:match("^%.") ~= nil
	end,
	is_always_hidden = function(name, bufnr)
		return false
	end,
})

require("oil-git-status").setup({
	show_ignored = true,
	symbols = {
		index = {
			["!"] = "!",
			["?"] = "?",
			["A"] = "A",
			["C"] = "C",
			["D"] = "D",
			["M"] = "M",
			["R"] = "R",
			["T"] = "T",
			["U"] = "U",
			[" "] = " ",
		},
		working_tree = {
			["!"] = "!",
			["?"] = "?",
			["A"] = "A",
			["C"] = "C",
			["D"] = "D",
			["M"] = "M",
			["R"] = "R",
			["T"] = "T",
			["U"] = "U",
			[" "] = " ",
		},
	},
})

require("oil-git").setup({
	highlights = {
		OilGitAdded = { fg = "#a6e3a1" },
		OilGitModified = { fg = "#f9e2af" },
		OilGitRenamed = { fg = "#cba6f7" },
		OilGitUntracked = { fg = "#89b4fa" },
		OilGitIgnored = { fg = "#6c7086" },
	},
})

require("oil-lsp-diagnostics").setup({})