# nvim 配置规范

## 快捷键

- 存储位置:
  - 原生api: `lua/configs/keymaps.lua`
  - 插件相关: `lua/plugins/~` 对应插件中配置

treesitter 相关:
- `<leader>v`: 智能选择
- `<leader>n`: node扩选
- `<leader>s`: node扩选
- `<BS>`: 减选
comment 相关:
- `<leader>c~`: 行注释
- `<leader>b~`: 块注释
lsp 相关: `<leader>l~`
debug 相关: `<leader>d`
其它: `<leader>u~`

基础功能插件:
nvim-treesitter*
Comment.nvim
nvim-dap
nvim-surround
flash.nvim
