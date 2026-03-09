local vim = vim
local option = vim.opt
local g = vim.g
local home = vim.fn.expand("~/")
local venv_python = home .. "/.dotfiles/.venv/bin/python"

-- =============================================================================
-- Python Provider
-- =============================================================================
g.loaded_python_provider = 0
g.python3_host_prog = venv_python
g.python3_host_prog_bin = home .. "/.dotfiles/.venv/bin/"

-- =============================================================================
-- UI - General
-- =============================================================================
option.termguicolors = true
option.encoding = "utf-8"
option.fileencoding = "utf-8"
option.title = true
option.hidden = true
option.wildmenu = true
option.wildmode = "full"
option.updatetime = 500
option.display = "lastline"
option.pumheight = 20

vim.cmd [[ hi ColorColumn ctermbg=lightgrey guibg=lightgrey ]]
option.colorcolumn = "79"
option.winbar = "%f%m"
option.winborder = "rounded"

-- =============================================================================
-- UI - Line Numbers
-- =============================================================================
option.number = true
option.numberwidth = 1
option.relativenumber = true

-- =============================================================================
-- UI - Text Display
-- =============================================================================
option.wrap = true
option.linebreak = true
option.breakindent = true
option.breakindentopt = "shift:4"
option.showbreak = "↳ "
option.showmatch = true
option.scrolloff = 3

-- =============================================================================
-- UI - Whitespace & Indentation
-- =============================================================================
option.expandtab = true
option.softtabstop = 4
option.tabstop = 4
option.shiftwidth = 4

-- =============================================================================
-- UI - Folding
-- =============================================================================
option.foldmethod = "indent"
option.foldlevelstart = 99
option.foldtext = "set foldtext"

local arrows = {
    right = "",
    left = "",
    up = "",
    down = "",
}

vim.opt.fillchars = {
    vert = "│",
    fold = "·",
    diff = "",
    foldclose = arrows.right,
    foldopen = arrows.down,
    foldinner = " "
}

-- =============================================================================
-- Search & Completion
-- =============================================================================
option.ignorecase = true
option.smartcase = true
option.showfulltag = true
option.keywordprg = ":help"
option.suffixesadd = ".tex,.latex,.java,.js,.hrl,.erl,.lisp,.asd,.lua"
option.path:append "**"

-- =============================================================================
-- Editing Behavior
-- =============================================================================
option.splitright = true
option.splitbelow = true
option.joinspaces = false
option.inccommand = "nosplit"

-- =============================================================================
-- Undo & Backup
-- =============================================================================
option.undolevels = 1000
option.undofile = true
option.undodir = home .. "/.vim"

local tmp_dir = home .. ".tmp"
option.backupdir = tmp_dir .. "//"
option.directory = tmp_dir .. "//"

-- =============================================================================
-- Tags
-- =============================================================================
option.tags = "./tags,tags"

-- =============================================================================
-- Clipboard
-- =============================================================================
option.clipboard = "unnamedplus"

-- =============================================================================
-- Messages
-- =============================================================================
option.messagesopt = "hit-enter,history:500,wait:1000"

-- =============================================================================
-- Diff
-- =============================================================================
vim.opt.diffopt = "internal,filler,closeoff,indent-heuristic,linematch:60,algorithm:histogram"

-- =============================================================================
-- List Characters (hidden chars)
-- =============================================================================
option.listchars = "tab:>-,trail:-,precedes:<,extends:>,"
option.list = true

-- =============================================================================
-- Format Options
-- =============================================================================
option.formatoptions = { c = true, q = true, r = true, n = true, j = true }
