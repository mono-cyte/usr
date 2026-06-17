-- 手动安装对应的formatter(from Mason)
local id = "stevearc/conform.nvim"

vim.pack.add({
	{ src = url(id) },
})

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff" },
		rust = { "rustfmt" },
		cpp = { "clang-format" },
		zig = { "zigfmt" },
		d = { "dfmt" },
		html = { "prettierd" },
		css = { "prettierd" },
		javascript = { "prettierd" },
		markdown = { "prettierd" },
		typescript = { "prettierd" },
		less = { "prettierd" },
		vue = { "prettierd" },
		json = { "prettierd" },
		yaml = { "prettierd" },
		toml = { "taplo" },
		tex = { "tex-fmt" },
	},
	formatters = {
		clang_format = {
			append_args = {
				"-style=file:" .. os.getenv("XDG_CONFIG_HOME") .. "/.clang-format",
			},
		},
		dfmt = {
			append_args = {
				"--config=" .. os.getenv("XDG_CONFIG_HOME")
			}
		},
		stylua = {
			append_args = {
				"--config-path",
				os.getenv("XDG_CONFIG_HOME") .. "/.stylua.toml",
			},
		}

	}
})


