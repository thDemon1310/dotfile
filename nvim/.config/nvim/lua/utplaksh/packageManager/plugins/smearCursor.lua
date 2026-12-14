vim.pack.add({
	"https://github.com/sphamba/smear-cursor.nvim",
})

require("smear_cursor").setup({
	-- smoothness: redraw more often (default is about 17 ms, roughly 60 fps)
	time_interval = 8, -- about 120 fps; use 16 if your terminal stutters

	-- the cursor head catches up fast, the tail follows a little slower
	stiffness = 0.8,
	trailing_stiffness = 0.5,

	-- keep typing crisp: short, fast animation in insert mode
	stiffness_insert_mode = 0.7,
	trailing_stiffness_insert_mode = 0.7,

	-- stop animating when the cursor is nearly there, which saves redraws
	distance_stop_animating = 0.5,

	-- Ghostty renders these symbols well, so the trail gets smoother edges
	legacy_computing_symbols_support = true,
})
