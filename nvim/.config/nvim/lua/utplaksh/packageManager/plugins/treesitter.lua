-- re-sync parsers after the plugin updates (must be registered before vim.pack.add)
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local d = ev.data
		if d.spec.name == "nvim-treesitter" and d.kind == "update" then
			if not d.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

local ts = require("nvim-treesitter")

local wanted = { "c", "cpp", "make", "bash", "lua", "zig" }

-- install only what is missing, so normal startups do no work
local have = ts.get_installed()
local missing = vim.iter(wanted)
	:filter(function(lang)
		return not vim.list_contains(have, lang)
	end)
	:totable()

if #missing > 0 then
	ts.install(missing)
end

-- turn on treesitter highlighting for any filetype that has a parser
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
