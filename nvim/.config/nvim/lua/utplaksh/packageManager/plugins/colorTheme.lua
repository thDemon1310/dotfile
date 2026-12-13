require("kanagawa").setup({
	compile = true, -- compiles colorscheme to bytecode for faster startup (run :KanagawaCompile after edits)
	undercurl = true,
	commentStyle = { italic = true },
	functionStyle = {},
	keywordStyle = { italic = true },
	statementStyle = { bold = true },
	typeStyle = {},
	transparent = true,
	dimInactive = false,
	terminalColors = true,
	colors = {
		palette = {},
		theme = {
			all = {
				ui = {
					-- Removes the solid background from line numbers, git signs, and fold columns
					bg_gutter = "none",
				},
			},
		},
	},
	overrides = function(colors)
		local theme = colors.theme
		return {
			-- Make floating windows (LSP hover, diagnostics, Mason, etc.) transparent
			NormalFloat = { bg = "none" },
			FloatBorder = { fg = theme.ui.fg_dim, bg = "none" },
			FloatTitle = { fg = theme.syn.fun, bg = "none", bold = true },

			-- Darken and sharpen completion/popup menus so text stays readable over transparency
			Pmenu = { fg = theme.ui.shade0, bg = "#0d0c0c" },
			PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
			PmenuSbar = { bg = "#0d0c0c" },
			PmenuThumb = { bg = theme.ui.bg_p2 },

			-- Clean up Telescope borders (if you use Telescope)
			TelescopeTitle = { fg = theme.ui.special, bold = true },
			TelescopePromptNormal = { bg = "none" },
			TelescopePromptBorder = { fg = theme.ui.fg_dim, bg = "none" },
			TelescopeResultsNormal = { fg = theme.ui.fg_dim, bg = "none" },
			TelescopeResultsBorder = { fg = theme.ui.fg_dim, bg = "none" },
			TelescopePreviewNormal = { bg = "none" },
			TelescopePreviewBorder = { fg = theme.ui.fg_dim, bg = "none" },

			-- Subtle, modern cursor line that doesn't clash with #000000
			CursorLine = { bg = "#121216" },
			CursorLineNr = { fg = theme.syn.number, bold = true },
		}
	end,
	theme = "wave",
	background = {
		dark = "wave",
		light = "lotus",
	},
})

vim.cmd("colorscheme kanagawa-wave")
