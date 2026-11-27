return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "VeryLazy",
	priority = 1000, -- 确保比LSP配置先加载
	config = function()
		require("tiny-inline-diagnostic").setup({
			-- 1. 风格预设: "modern", "classic", "minimal", "powerline", "ghost", "simple", "nonerdfont", "amongus"
			preset = "modern",

			-- 2. 背景与高亮
			transparent_bg = false,  -- 诊断背景是否透明
			transparent_cursorline = true, -- 光标行上的诊断背景是否透明
			hi = {
				error = "DiagnosticError",
				warn = "DiagnosticWarn",
				info = "DiagnosticInfo",
				hint = "DiagnosticHint",
				arrow = "NonText",
				background = "CursorLine",
				mixing_color = "Normal", -- 背景混合色，可选 "None" 或 "#RRGGBB"
			},

			-- 3. 符号与图标 (如需自定义，可在此处覆盖 preset 的默认设置)
			-- signs = { left = "", right = "", diag = "●", arrow = "    ", up_arrow = "    ", vertical = " │", vertical_end = " └" },

			-- 4. 性能与显示选项
			options = {
				show_source = { enabled = true, if_many = false }, -- 显示诊断来源 (如 lua_ls)
				use_icons_from_diagnostic = false,         -- 是否使用 vim.diagnostic.config 中的图标
				throttle = 20,                             -- 更新频率(ms)，越高越省CPU，0为即时更新
				softwrap = 30,                             -- 超过多少字符后自动换行

				-- 多行诊断配置
				multilines = {
					enabled = true, -- 开启多行诊断
					always_show = true, -- 是否始终显示所有诊断（否则仅在光标行显示）
				},

				-- 溢出处理: "wrap" (换行), "none" (不截断), "oneline" (保持单行)
				overflow = { mode = "wrap", padding = 0 },
			},
		})

		-- 5. 关键步骤：禁用 Neovim 默认的 virtual_text，避免重复显示
		vim.diagnostic.config({ virtual_text = false })
	end,
}
