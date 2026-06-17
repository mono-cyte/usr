-- blink.cmp 自动补全

local id = "saghen/blink.cmp"

vim.pack.add({
	{ src = url("xzbdmw/colorful-menu.nvim") },
	{ src = url("rafamadriz/friendly-snippets") },
	{ src = url("saghen/blink.lib") },
	{ src = url(id) },
})

local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup({
	keymap = { preset = "super-tab" },
	completion = {
		keyword = { range = 'full' },
		menu = {
			auto_show = true,
			draw = {
				columns = {
					{ "label",     "label_description", gap = 1 },
					{ "kind_icon", "kind" }
				},
			},
		},
		ghost_text = { enabled = true },
		documentation = { auto_show = true },
		accept = { auto_brackets = { enabled = false } },
		list = { selection = { preselect = false, auto_insert = true, } }
	},
	cmdline = {
		keymap = { preset = "cmdline" },
		completion = {
			menu = { auto_show = true },
			list = { selection = { preselect = false, auto_insert = true } },
		},
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	fuzzy = { implementation = "rust" },
})
