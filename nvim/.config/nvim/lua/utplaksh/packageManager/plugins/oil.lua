vim.pack.add({
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/benomahony/oil-git.nvim",
})

require("oil").setup({
	default_file_explorer = true,
	columns = { "icon" },
	view_options = {
		show_hidden = true,
	},
})

require("oil-git").setup({
	show_file_highlights = true,
	show_directory_highlights = true,
	symbol_position = "eol",

	-- ignored files (compiled binaries, build/, .o files) are noise, and
	-- showing them makes the plugin do extra git work on every refresh
	show_ignored_files = false,
	show_ignored_directories = false,

	debounce_ms = 100, -- wait a moment before re-running git after changes
})
vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })
