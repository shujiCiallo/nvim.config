-- Fallback decoding for terminals that leave the kitty keyboard protocol
-- (CSI u) enabled when they exec nvim -- e.g. yazi -> $EDITOR.
-- Normally nvim negotiates this itself; these mappings only fire if the raw
-- CSI u sequences reach us, so they are harmless on a clean terminal.
local function window_move(action, wincmd)
	return function()
		local ok, splits = pcall(require, "smart-splits")
		if ok and type(splits[action]) == "function" then
			splits[action]()
		else
			vim.cmd("wincmd " .. wincmd)
		end
	end
end

-- modifier 5 = Ctrl in the kitty keyboard protocol
local csi_u_maps = {
	["\x1b[104;5u"] = window_move("move_cursor_left", "h"),  -- Ctrl-h
	["\x1b[106;5u"] = window_move("move_cursor_down", "j"),  -- Ctrl-j
	["\x1b[107;5u"] = window_move("move_cursor_up", "k"),    -- Ctrl-k
	["\x1b[108;5u"] = window_move("move_cursor_right", "l"), -- Ctrl-l
}

for seq, fn in pairs(csi_u_maps) do
	vim.keymap.set({ "n", "v", "o" }, seq, fn,
		{ noremap = true, silent = true, desc = "CSI-u window navigation" })
end

-- Some terminals (WezTerm with kitty protocol) report Ctrl-h as Backspace,
-- and terminfo may declare kbs=^H, so the <C-h> mapping never fires.
-- Treat <BS> as the same left-window move in normal/visual/operator modes.
vim.keymap.set({ "n", "v", "o" }, "<BS>", window_move("move_cursor_left", "h"),
	{ noremap = true, silent = true, desc = "BS as Ctrl-h fallback" })
