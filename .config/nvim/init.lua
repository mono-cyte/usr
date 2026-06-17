gh_https = "https://github.com/"
gh_ssh = "git@github.com:"
cb_https = 'https://codeberg.org/'
cb_ssh = "git@codeberg.org:"

function url(id)
	return gh_ssh .. id
end

require("configs")
require("loadPlugins")

vim.opt.runtimepath:append("D:/zig.nvim")
require("zig").setup()
