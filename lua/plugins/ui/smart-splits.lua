return {
	"mrjones2014/smart-splits.nvim",
	version = ">=1.0.0", -- 推荐使用语义化版本
	-- 根据官方建议，为了确保与 WezTerm 的集成稳定，不要延迟加载
	lazy = false,
	opts = {
		-- 在调整大小时忽略侧边栏文件类型，防止 nvim-tree 被意外缩放
		ignored_filetypes = { "NvimTree" },
		-- 光标到达边缘时的行为：'wrap' (循环), 'split' (新建分屏), 'stop' (停止)
		move = {
			at_edge = 'wrap',
		},
		-- 调整窗口大小时，每次移动的行/列数
		resize = {
			amount = 5,
		},
	},
	config = function(_, opts)
		require("smart-splits").setup(opts)

		-- 设置窗口间跳转的快捷键 (Ctrl + h/j/k/l)
		vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left, { desc = "跳转到左侧窗口" })
		vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down, { desc = "跳转到下方窗口" })
		vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up, { desc = "跳转到上方窗口" })
		vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right, { desc = "跳转到右侧窗口" })

		-- 设置调整窗口大小的快捷键 (Alt + h/j/k/l)
		vim.keymap.set("n", "<A-h>", require("smart-splits").resize_left, { desc = "向左调整窗口" })
		vim.keymap.set("n", "<A-j>", require("smart-splits").resize_down, { desc = "向下调整窗口" })
		vim.keymap.set("n", "<A-k>", require("smart-splits").resize_up, { desc = "向上调整窗口" })
		vim.keymap.set("n", "<A-l>", require("smart-splits").resize_right, { desc = "向右调整窗口" })
	end,
}
