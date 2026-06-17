
if vim.fn.has("win32") then
    vim.opt.shell = "pwsh"
else
    vim.opt.shell = "bash"
end