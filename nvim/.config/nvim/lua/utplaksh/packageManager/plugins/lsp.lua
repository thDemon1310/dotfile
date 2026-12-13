vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("clangd", {
	cmd = {
		"clangd",
		"--background-index",
		"--header-insertion=never",
		"--completion-style=detailed",
		"--function-arg-placeholders=true",
	},
})

vim.lsp.enable("clangd")
-- vim.lsp.enable({ "clangd", "zls" })  -- when you start Zig

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
		end
		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("gD", vim.lsp.buf.declaration, "Go to declaration")
		map("gr", vim.lsp.buf.references, "References")
		map("gi", vim.lsp.buf.implementation, "Implementation")
		map("<leader>rn", vim.lsp.buf.rename, "Rename")
		map("<leader>ca", vim.lsp.buf.code_action, "Code action")
		map("df", vim.diagnostic.open_float, "Line diagnostics")
		map("<leader>q", vim.diagnostic.setqflist, "Diagnostics to quickfix")
	end,
})

vim.diagnostic.config({
	virtual_text = true,
	underline = true,
	severity_sort = true,
})
