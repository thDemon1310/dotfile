-- theme first, so nothing flashes in default colors
require("utplaksh.packageManager.plugins.colorTheme")

-- icons must load before oil and telescope
require("utplaksh.packageManager.plugins.icons")

require("utplaksh.packageManager.plugins.treesitter")
require("utplaksh.packageManager.plugins.oil")
require("utplaksh.packageManager.plugins.gitSigns")
require("utplaksh.packageManager.plugins.lazygit")
require("utplaksh.packageManager.plugins.telescope")

-- language tooling: order matters
require("utplaksh.packageManager.plugins.mason") -- puts mason's bin on PATH
require("utplaksh.packageManager.plugins.blink") -- lsp needs its capabilities
require("utplaksh.packageManager.plugins.lsp")
require("utplaksh.packageManager.plugins.conform")

-- looks
require("utplaksh.packageManager.plugins.luaLine")
require("utplaksh.packageManager.plugins.smearCursor")
require("utplaksh.packageManager.plugins.imageInTerminal")
require("utplaksh.packageManager.plugins.colorizer")
