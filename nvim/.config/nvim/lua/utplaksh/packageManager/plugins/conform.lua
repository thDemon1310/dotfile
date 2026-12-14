vim.pack.add({
	"https://github.com/stevearc/conform.nvim",
})

local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		c = { "clang-format" },
		-- cpp = { "clang-format" },
		-- zig = { "zigfmt" },  -- uncomment when you start Zig
        lua = { "stylua" },  
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})

vim.keymap.set("n", "<A-F>", function()
	conform.format({ async = false, lsp_format = "fallback" })
end, { desc = "Format buffer" })
