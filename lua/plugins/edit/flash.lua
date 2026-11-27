return {
	"folke/flash.nvim",
	event = "VeryLazy",
	---@type Flash.Config
	opts = {},
	-- 全部用 <leader> 前缀，不覆盖任何 Vim 内置键（s=cl、r=replace 等保持原样）
	keys = {
		{ "<leader>s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash 跳转" },
		{ "<leader>S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash 语法树跳转" },
		{ "<leader>r", mode = "o", function() require("flash").remote() end, desc = "Flash 远程跳转" },
		{ "<leader>R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Flash 语法树搜索" },
		{ "<C-s>", mode = "c", function() require("flash").toggle() end, desc = "开关 Flash 搜索" },
	},
}
