vim.pack.add({
	-- snippet library (data only, blink loads it automatically)
	"https://github.com/rafamadriz/friendly-snippets",
	{
		src = "https://github.com/saghen/blink.cmp",
		version = vim.version.range("1.*"),
	},
})

require("blink.cmp").setup({
	keymap = {
		preset = "default", -- <C-space> open, <C-n>/<C-p> select, <C-y> accept, <C-e> close
		["<Tab>"] = { "snippet_forward", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "fallback" },
	},

	appearance = { nerd_font_variant = "mono" },

	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 300 },
		menu = {
			draw = {
				treesitter = { "lsp" }, -- syntax-highlight the items, nice for C types
				components = {
					-- icons from mini.icons, which you already have
					kind_icon = {
						text = function(ctx)
							local icon = require("mini.icons").get("lsp", ctx.kind)
							return icon
						end,
						highlight = function(ctx)
							local _, hl = require("mini.icons").get("lsp", ctx.kind)
							return hl
						end,
					},
				},
			},
		},
	},

	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
		providers = {
			-- snippets only after 2 typed characters, so they don't flood the menu
			snippets = { min_keyword_length = 2 },
			-- buffer words rank below real LSP results
			buffer = { score_offset = -3 },
		},
	},

	signature = { enabled = true },

	-- uses the fast Rust matcher, and falls back to Lua with a warning if the binary is missing
	fuzzy = { implementation = "prefer_rust_with_warning" },
})
