vim.pack.add({
	{ src = url("nvim-treesitter/nvim-treesitter-context") },
	{ src = url("nvim-treesitter/nvim-treesitter-textobjects") },
})

require("treesitter-context").setup({
	enable = true,         -- Enable this plugin (Can be enabled/disabled later via commands)
	multiwindow = false,   -- Enable multiwindow support.
	max_lines = 0,         -- How many lines the window should span. Values <= 0 mean no limit.
	min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
	line_numbers = true,
	multiline_threshold = 20, -- Maximum number of lines to show for a single context
	trim_scope = "outer",  -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
	mode = "cursor",       -- Line used to calculate context. Choices: 'cursor', 'topline'
	-- Separator between context and content. Should be a single character string, like '-'.
	-- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
	separator = nil,
	zindex = 20,  -- The Z-index of the context window
	on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
})

-- require("nvim-treesitter.configs").setup({
-- 	-- 参考 `queries/<lang>/<query_group>.scm 文件内的 query_group
-- 	textobjects = {
-- 		-- 选择textobj
-- 		-- 一般模式: <operation> + <selection>
-- 		select = {
-- 			enable = true,

-- 			lookahead = true,

-- 			keymaps = {
-- 				["af"] = { query = "@function.outer", desc = "Select outer function" },
-- 				["if"] = { query = "@function.inner", desc = "Select inner function" },
-- 				["ac"] = { query = "@class.outer", desc = "Select outer class" },
-- 				["ic"] = { query = "@class.inner", desc = "Select inner class" },
-- 				["as"] = { query = "@local.scope", query_group = "locals", desc = "Select language scope" },
-- 			},
-- 			include_surrounding_whitespace = false,
-- 		},
-- 		-- 交换同级代码块
-- 		swap = {
-- 			enable = true,
-- 			swap_previous = {
-- 				["<leader>A"] = { query = "@parameter.inner", desc = "Swap preivous param" },
-- 			},
-- 			swap_next = {
-- 				["<leader>a"] = { query = "@parameter.inner", desc = "Swap next param" },
-- 			},
-- 		},
-- 		move = {
-- 			enable = true,
-- 			set_jumps = true, -- jumplist
-- 			goto_next_start = {
-- 				["]m"] = { query = "@function.outer", desc = "Next method start" },
-- 				["]]"] = { query = "@class.outer", desc = "Next class start" },

-- 				-- 等效: ["]o"] = "@loop.*",
-- 				["]o"] = { query = { "@loop.inner", "@loop.outer" }, desc = "Next loop start" },
-- 				--
-- 				-- 以下为 nvim-treesitter 提供的 `locals.scm` `folds.scm`
-- 				["]s"] = { query = "@local.scope", query_group = "locals", desc = "Next scope start" },
-- 				["]z"] = { query = "@fold", query_group = "folds", desc = "Next fold start" },
-- 			},
-- 			goto_next_end = {
-- 				["]M"] = { query = "@function.outer", desc = "Next method end" },
-- 				["]["] = { "@class.outer", desc = "Next class end" },
-- 			},
-- 			goto_previous_start = {
-- 				["[m"] = { query = "@function.outer", desc = "Prev method start" },
-- 				["[["] = { query = "@class.outer", desc = "Prev class start" },
-- 			},
-- 			goto_previous_end = {
-- 				["[M"] = { query = "@function.outer", desc = "Prev method end" },
-- 				["[]"] = { query = "@class.outer", desc = "Prev class end" },
-- 			},
-- 		},
-- 	},
-- })
