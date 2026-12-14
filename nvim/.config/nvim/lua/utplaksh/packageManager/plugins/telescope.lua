-- build fzf-native after install/update (must be registered before vim.pack.add)
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local d = ev.data
		if d.spec.name == "telescope-fzf-native.nvim" and (d.kind == "install" or d.kind == "update") then
			vim.system({ "make" }, { cwd = d.path }):wait()
		end
	end,
})

vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
})

local telescope = require("telescope")
local actions = require("telescope.actions")

telescope.setup({
	defaults = {
		prompt_prefix = "  ",
		path_display = { "smart" },
		-- sorting_strategy = "ascending",
		layout_strategy = "horizontal",
		layout_config = {
			width = 0.9,
			height = 0.85,
			preview_width = 0.55,
		},
		file_ignore_patterns = { "%.o$", "%.a$", "%.out$", "^%.git/", "^build/", "^zig%-cache/", "^%.zig%-cache/" },
		mappings = {
			i = {
				["<esc>"] = actions.close,
			},
		},
	},
	pickers = {
		find_files = {
			-- ripgrep is much faster than the default finder
			find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
		},
		buffers = {
			sort_mru = true,
			ignore_current_buffer = true,
		},
	},
	extensions = {
		fzf = {
			fuzzy = true, -- false will only do exact matching
			override_generic_sorter = true, -- override the generic sorter
			override_file_sorter = true, -- override the file sorter
			case_mode = "smart_case", -- or "ignore_case" or "respect_case"
			-- the default case_mode is "smart_case"
		},
	},
})

-- native fzf sorter (falls back silently if the build is missing)
pcall(telescope.load_extension, "fzf")

local builtin = require("telescope.builtin")
local map = vim.keymap.set

map("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
map("n", "<leader>fg", builtin.live_grep, { desc = "Grep project" })
map("n", "<leader>fw", builtin.grep_string, { desc = "Grep word under cursor" })
map("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
map("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })
map("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })
map("n", "<leader>fd", builtin.diagnostics, { desc = "Diagnostics" })
map("n", "<leader>fs", builtin.lsp_document_symbols, { desc = "Symbols in file" })
map("n", "<leader>fS", builtin.lsp_dynamic_workspace_symbols, { desc = "Symbols in project" })
map("n", "<leader>fm", builtin.man_pages, { desc = "Man pages" })
map("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })
