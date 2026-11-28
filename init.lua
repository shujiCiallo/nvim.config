-- 引导 lazy.nvim 自动安装
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git", "clone", "--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

--加载基础配置
require("config.options")
require("config.keymaps")
require("config.keys_csi") -- CSI-u fallback for yazi/tmux-launched nvim

-- ============================================================
-- 光标特效开关：改下面这一行即可（重启 nvim 生效）
--   可同时启用多个（当前配置）：
--     { "smear", "cursorline" } -> 粉色拖尾 + 行/单词高亮 同时开
--   只启用一个也可写字符串：
--     "smear"      -> 仅粉色拖尾 smear-cursor.nvim
--     "cursorline" -> 仅行/单词高亮 nvim-cursorline
--     "none"       -> 全关（用 nvim 原生光标）
-- 拖尾与高亮互不冲突；多个动画类插件才需要避免同时开。
-- ============================================================
vim.g.cursor_effect = { "smear", "cursorline" }

-- 判断某个光标效果是否启用（兼容字符串与列表两种写法）
function _G.cursor_effect_on(name)
	local v = vim.g.cursor_effect
	if type(v) == "string" then
		return v == name
	end
	if type(v) == "table" then
		for _, item in ipairs(v) do
			if item == name then
				return true
			end
		end
	end
	return false
end

--加载插件(按分类扫描 lua/plugins/ 下的子目录)
require("lazy").setup({
	spec = {
		{ import = "plugins.cursor" },
		{ import = "plugins.edit" },
		{ import = "plugins.lsp" },
		{ import = "plugins.ui" },
	},
})
