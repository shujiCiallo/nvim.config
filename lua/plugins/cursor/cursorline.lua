return {
	"ya2s/nvim-cursorline", -- 原 yamatsum/nvim-cursorline，已迁移
	enabled = function() return cursor_effect_on("cursorline") end,
	event = "VeryLazy",
	config = function()
		-- 原生 cursorline 常亮：移动瞬间跟手。
		-- 插件自带的 cursorline 靠 timeout 实现（移动时先关高亮、停下才恢复），数值调再小也有延迟感。
		vim.opt.cursorline = true
		vim.opt.cursorlineopt = "both"
		require("nvim-cursorline").setup({
			cursorline = {
				enable = false, -- 交给原生 cursorline，即时响应
			},
			cursorword = {
				enable = true,
				min_length = 1, -- 单词最短长度才高亮
				hl = { underline = true },
			},
		})
	end,
}
