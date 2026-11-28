# Neovim 配置 · 快捷键速查表

> 默认 `<leader>` = **空格键 (Space)**。两套环境（Windows 主机 / Ubuntu 虚拟机）共用本仓库。

## 🪟 全局与窗口控制

| 快捷键 | 功能 |
|---|---|
| `<leader>w` | 保存当前文件 |
| `<leader>q` | 退出当前窗口 |
| `Ctrl + h` | 切换到左侧窗口 |
| `Ctrl + j` | 切换到下方窗口 |
| `Ctrl + k` | 切换到上方窗口 |
| `Ctrl + l` | 切换到右侧窗口 |

> `<C-h/j/k/l>` 由 `smart-splits` 处理，光标到达边缘时会循环到另一侧（`at_edge = "wrap"`）。
> WezTerm 中已关闭全局接管 `Ctrl+h/j/k/l`（见下方「yazi / WezTerm 兼容」），否则按键会被终端吞掉。

## 📁 文件树 (nvim-tree)

| 快捷键 | 功能 |
|---|---|
| `<leader>e` | 打开 / 关闭侧边栏文件树 |
| `a` | 新建文件 / 文件夹 |
| `d` | 删除文件 / 文件夹 |
| `r` | 重命名文件 / 文件夹 |
| `o` | 打开文件或展开 / 折叠文件夹 |
| `q` | 关闭文件树侧边栏 |

## 🔭 模糊搜索 (Telescope)

| 快捷键 | 功能 |
|---|---|
| `<leader>ff` | 查找项目中的文件 (Find Files) |
| `<leader>fg` | 全局实时搜索文本 (Live Grep) |
| `<leader>fb` | 查找已打开的缓冲区 (Buffers) |
| `<leader>fr` | 查找最近打开过的文件 (Recent) |
| `Ctrl + n / p` | 在搜索结果中向下 / 向上移动 |
| `Enter` | 在当前窗口打开选中项 |
| `Ctrl + v` | 垂直分屏打开选中项 |
| `Ctrl + x` | 水平分屏打开选中项 |

## ⚡ 快速跳转 (flash.nvim)

| 快捷键 | 功能 |
|---|---|
| `<leader>s` | 在当前可见区域按字符跳转 |
| `<leader>S` | 基于 Treesitter 语法节点跳转 |
| `<leader>r` / `<leader>R` | 跳转并进入 / 退出搜索模式 |
| `Ctrl + s` | 在插入模式下快速跳转 |

## 💡 按键提示 (which-key.nvim)

| 快捷键 | 功能 |
|---|---|
| `<leader>` 后停顿约 0.4 秒 | 自动弹出当前可用的按键提示 |
| `<leader>?` | 手动显示当前缓冲区的按键提示 |
| `<leader>f` | 提示为「查找 / Telescope」分组 |
| `<leader>c` | 提示为「代码操作」分组 |

## 🧠 代码智能 (LSP)

| 快捷键 | 功能 |
|---|---|
| `gd` | 跳转到变量 / 函数定义 |
| `gr` | 查找变量 / 函数的所有引用 |
| `K` | 悬停显示文档 (Hover) |
| `<leader>rn` | 重命名变量 / 函数 |
| `<leader>ca` | 代码操作 (Code Action) |
| `[d` / `]d` | 上一个 / 下一个错误或警告 |

Python 的 pyright 在 Windows 上直接用 Mason 自带的 `pyright-langserver`；在 Ubuntu 虚拟机上检测到 `~/.local/bin/pyright-langserver-node20` 存在时自动改用它（系统 Node 版本过旧）。两端共用一份配置，无需手改。

## 💅 代码格式化 (conform.nvim)

| 快捷键 | 功能 |
|---|---|
| `<leader>f` | 手动格式化当前文件（C/C++、Python、Lua） |
| 保存时自动 | `:w` / `<leader>w` 自动格式化 |

## ⌨️ 代码补全 (nvim-cmp，插入模式)

| 快捷键 | 功能 |
|---|---|
| `Ctrl + Space` | 手动触发补全菜单 |
| `Ctrl + e` | 取消 / 关闭补全菜单 |
| `Enter` | 确认选中补全项 |
| `Tab` / `Shift + Tab` | 在补全菜单中向下 / 向上选择 |

## ✨ 光标特效

`init.lua` 里的 `vim.g.cursor_effect` 控制光标效果，目前保留：

```lua
vim.g.cursor_effect = { "smear", "cursorline" }
```

- `smear`：`smear-cursor.nvim` 光标拖尾；`<leader>us` 手动切换键已注释掉，如需手动开关可取消注释。
- `cursorline`：高亮当前所在行。

## 🔧 yazi / WezTerm 兼容（踩坑记录）

从 yazi 用 `$EDITOR` 启动 nvim 时，终端的 kitty 键盘协议 (CSI u) 状态可能残留，导致 `<C-h/j/k/l>` 失效；WezTerm 若全局接管这些键，也会在 nvim 收到之前把按键吞掉。已做三层处理：

1. **`~/scripts/nvim-editor`**（不在此仓库内）：启动 nvim 前在主屏和 alt-screen 复位 kitty / modifyOtherKeys 状态。yazi 通过 `$EDITOR` 调用它。
2. **`lua/config/keys_csi.lua`**：把 CSI-u 原始序列（`ESC[104/106/107/108;5u`）以及 `<BS>` 兜底映射到四向切窗，终端编码异常时仍能工作。
3. **WezTerm 侧**：`config/nvim-mode.lua` 中 `enable_smart_splits = false`，WezTerm 不再全局拦截 `Ctrl+h/j/k/l`。切 pane 改用 `LEADER (ALT+CTRL+空格) + v` 键层的 `hjkl`。详见 [wezterm_config](https://github.com/shujiCiallo/wezterm_config) 的 README。

## 📌 Treesitter

解析器安装改为后台执行，且只有解析器实际可用时才启用高亮，避免新环境下打开任意文件都报 `Parser could not be created`。
