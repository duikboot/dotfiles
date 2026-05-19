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
vim.opt.diffopt = "vertical,internal,filler,closeoff,indent-heuristic,linematch:60,algorithm:histogram"

-- =============================================================================
-- List Characters (hidden chars)
-- =============================================================================
option.listchars = "tab:>-,trail:-,precedes:<,extends:>,"
option.list = true

-- =============================================================================
-- Format Options
-- =============================================================================
option.formatoptions = { c = true, q = true, r = true, n = true, j = true }


-- Experimental UI2: floating cmdline and messages
-- option.cmdheight = 0
-- UI2 provides floating windows for cmdline and messages instead of the traditional
-- command line area. Each message type can be routed to different UI components:
-- - cmd: compact command line area (height 0.5 of screen)
-- - msg: message display area (height 0.3, auto-dismiss after 5000ms)
-- - pager: full-height pager for longer output
-- - dialog: dialog window (height 0.5)
-- Empty string '' routes to 'msg' by default
require('vim._core.ui2').enable({
    enable = true,
    msg = {
--         -- Mapping message types to UI components
--         -- Targets: 'cmd' = compact command line, 'msg' = message area, 'pager' = full-height, 'dialog' = dialog window
--         targets = {
--             -- Maps message types to their target UI component
--             -- Available targets: 'cmd' (compact), 'msg' (messages), 'pager' (full-height), 'dialog'
--             [''] = 'msg',   -- default fallback for empty string
--             empty = 'cmd',  -- empty messages
--             bufwrite = 'msg', -- file write messages
--             confirm = 'cmd', -- confirmation prompts
--             emsg = 'pager', -- error messages (use pager for long traces)
--             echo = 'msg',   -- echo output
--             echomsg = 'msg', -- echomsg output
--             echoerr = 'pager', -- errors (use pager for full error details)
--             completion = 'cmd', -- completion menu
--             list_cmd = 'pager', -- list command output
--             lua_error = 'pager', -- Lua errors (use pager for stack traces)
--             lua_print = 'msg', -- Lua print output
--             -- progress = 'pager', -- progress messages
--             -- rpc_error = 'pager', -- RPC errors
--             -- quickfix = 'msg', -- quickfix messages
--             -- search_cmd = 'cmd', -- search command input
--             -- search_count = 'cmd', -- search count display
--             -- shell_cmd = 'pager', -- shell command output
--             -- shell_err = 'pager', -- shell errors
--             -- shell_out = 'pager', -- shell stdout
--             -- shell_ret = 'pager', -- shell return values
--             -- undo = 'msg',   -- undo messages
--             -- verbose = 'pager', -- verbose output
--             -- wildlist = 'cmd', -- wildmenu completions
--             -- wmsg = 'msg',   -- warning messages
--             -- typed_cmd = 'cmd', -- typed command display
--         },
--         -- Configuration for specific UI components
--         cmd = {
--             height = 0.5, -- 50% of screen height for command line
--         },
--         dialog = {
--             height = 0.5, -- 50% of screen height for dialog windows
--         },
--         msg = {
--             height = 0.3, -- 30% of screen height for messages
--             timeout = 5000, -- auto-dismiss after 5 seconds (in milliseconds)
--         },
--         pager = {
--             height = 0.5, -- 50% of screen height for pager (full-height output)
--         },
    },
 })
