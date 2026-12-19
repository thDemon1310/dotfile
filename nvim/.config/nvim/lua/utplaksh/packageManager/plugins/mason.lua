vim.pack.add({
	-- server definitions (cmd, filetypes, root markers)
	"https://github.com/neovim/nvim-lspconfig",
	-- installer for tools
	"https://github.com/mason-org/mason.nvim",
	-- auto-install the tools listed below
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

require("mason").setup()

require("mason-tool-installer").setup({
	ensure_installed = {
		-- "clangd",
		-- "clang-format",
		"stylua", -- add when you want Lua formatting
	},
	start_delay = 3000, -- install checks run after startup, not during it
})
