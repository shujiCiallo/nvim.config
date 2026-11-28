return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		delay = 400, -- 按下 leader 后多久弹出提示
		spec = {
			-- 给已有的 <leader> 前缀加分组说明，去掉按键时的"歧义等待"
			{ "<leader>f", group = "查找 / Telescope" },
			{ "<leader>c", group = "代码操作" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "显示当前缓冲区的按键提示",
		},
	},
}
