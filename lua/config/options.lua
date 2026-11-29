local opt = vim.opt

opt.number = true
opt.relativenumber = true
-- 全局缩进：所有文件按 Tab / 自动缩进都用 4 个空格（不用真 Tab 字符）
opt.expandtab = true        -- 按 Tab 键插入空格，而不是 \t
opt.tabstop = 4             -- 一个 \t 显示宽度
opt.softtabstop = 4         -- 按 Tab / Backspace 时移动 4 列
opt.shiftwidth = 4          -- >> << 和自动缩进的宽度
opt.autoindent = true       -- 换行时继承上一行缩进
opt.smartindent = true      -- 按语法智能缩进
opt.termguicolors = true
opt.signcolumn = "yes"
opt.updatetime = 300
opt.clipboard = "unnamedplus"
