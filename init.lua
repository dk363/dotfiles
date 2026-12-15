-- 显示空白字符与缩进参考线
vim.opt.list = true
vim.opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
  leadmultispace = "│   ", -- 每 4 个前导空格显示一条竖线
}

-- 与系统剪贴板打通：普通 y/p 直接走系统剪贴板（Wayland 下由 wl-copy 提供）
vim.opt.clipboard = "unnamedplus"

-- 针对 Python 文件确保 4 空格缩进设置
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.listchars:append({ leadmultispace = "│   " })
  end,
})

-- 调整参考线高亮，使其清晰但不过于刺眼
local function set_whitespace_hl()
  vim.api.nvim_set_hl(0, "Whitespace", { fg = "#5c6370", ctermfg = 242 })
end
set_whitespace_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_whitespace_hl,
})

-- 快捷键：切换垂直标尺（cursorcolumn），方便查看深层嵌套对齐
-- 默认 <leader> 为反斜杠 \，即按 \c 切换
vim.keymap.set("n", "<leader>c", function()
  vim.opt_local.cursorcolumn = not vim.opt_local.cursorcolumn:get()
end, { desc = "Toggle vertical cursor column" })
