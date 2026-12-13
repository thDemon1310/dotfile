-- Markdown Preview
-- Build hook (must be registered before vim.pack.add)

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local data = ev.data

		if data.spec.name == "markdown-preview.nvim" and (data.kind == "install" or data.kind == "update") then
			vim.system({ "./install.sh" }, { cwd = data.path .. "/app" }):wait()
		end
	end,
})

-- Install plugin
vim.pack.add({
	"https://github.com/sammaji/markdown-preview.nvim",
})

-- Configuration
vim.g.mkdp_filetypes = { "markdown" }

-- Keymap
vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Markdown Preview" })
