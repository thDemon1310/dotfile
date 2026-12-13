-- recompile the cache whenever the plugin is installed or updated
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local d = ev.data
		if d.spec.name == "kanagawa.nvim" and (d.kind == "install" or d.kind == "update") then
			vim.schedule(function()
				pcall(vim.cmd, "KanagawaCompile")
			end)
		end
	end,
})

vim.pack.add({
	"https://github.com/rebelot/kanagawa.nvim",
})

require("kanagawa").setup({
	compile = true, -- run :KanagawaCompile after editing this file
	commentStyle = { italic = true },
	keywordStyle = { italic = true },
	statementStyle = { bold = true },
	transparent = true,
	colors = {
		theme = {
			all = { ui = { bg_gutter = "none" } },
		},
	},
	overrides = function(colors)
		local theme = colors.theme
		return {
			NormalFloat = { bg = "none" },
			FloatBorder = { fg = theme.ui.fg_dim, bg = "none" },
			FloatTitle = { fg = theme.syn.fun, bg = "none", bold = true },

			Pmenu = { fg = theme.ui.shade0, bg = "#0d0c0c" },
			PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
			PmenuSbar = { bg = "#0d0c0c" },
			PmenuThumb = { bg = theme.ui.bg_p2 },

			-- telescope (harmless until you install it)
			TelescopeTitle = { fg = theme.ui.special, bold = true },
			TelescopePromptNormal = { bg = "none" },
			TelescopePromptBorder = { fg = theme.ui.fg_dim, bg = "none" },
			TelescopeResultsNormal = { fg = theme.ui.fg_dim, bg = "none" },
			TelescopeResultsBorder = { fg = theme.ui.fg_dim, bg = "none" },
			TelescopePreviewNormal = { bg = "none" },
			TelescopePreviewBorder = { fg = theme.ui.fg_dim, bg = "none" },

			CursorLine = { bg = "#121216" },
			CursorLineNr = { fg = theme.syn.number, bold = true },
		}
	end,
})

vim.cmd.colorscheme("kanagawa-wave")
