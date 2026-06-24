local modules = {
    -- "plugins.treesitter",
    -- "plugins.treesitter_context",
    "plugins.null_ls",
    -- "plugins.gitsigns",
    "plugins.vlime",
    "plugins.neoterm",
    -- "plugins.trouble",
    "plugins.hlslens",
    "plugins.telekasten",

    "plugins.dap",

    -- "plugins.neotree",
    "duikboot.keymaps",
    "duikboot.utils",
    "duikboot.autocmds",
}

for _, name in ipairs(modules) do
    package.loaded[name] = nil
    require(name)
end


-- Populate loclist with the current buffer diagnostics
-- local DiagnosticCLocation = vim.api.nvim_create_augroup("DiagnosticCLocation", { clear = true })
--
-- vim.api.nvim_create_autocmd({"DiagnosticChanged"}, {
--   callback = function()
--     print("Updating loclist with current buffer diagnostics")
--     vim.diagnostic.setloclist({open = false})
--   end,
--   group = DiagnosticCLocation,
-- })
--
--
-- namespace for the extmarks. It will make it easier to clean up later
local EASYMOTION_NS = vim.api.nvim_create_namespace('EASYMOTION_NS')
-- Characters to use as labels. Note how we only use the letters from lower
-- to upper case in ascending order of how easy to type them in qwerty layout
local EM_CHARS = vim.split('fjdkslgha;rueiwotyqpvbcnxmzFJDKSLGHARUEIWOTYQPVBCNXMZ', '')

local function easy_motion()
    print("Easy motion triggered")
    local char1 = vim.fn.nr2char(vim.fn.getchar())
    local char2 = vim.fn.nr2char(vim.fn.getchar())
    print("Characters entered: " .. char1 .. char2)
    -- implementation will go here
end

local function toggle()
    local toggles = {
        ["true"] = "false",
        ["True"] = "False",
        ["always"] = "never",
        ["yes"] = "no",
        ["1"] = "0",
        ["on"] = "off",
        ["&&"] = "||",
        ["+"] = "-",
        ["<"] = ">",
        ["<="] = ">=",
        ["let"] = "const",
    }

    local cword = vim.fn.expand("<cword>")
    local newWord
    for word, opposite in pairs(toggles) do
        if cword == word then
            newWord = opposite
        end
        if cword == opposite then
            newWord = word
        end
    end
    if newWord then
        local prevCursor = vim.api.nvim_win_get_cursor(0)
        vim.cmd.normal({ '"_ciw' .. newWord, bang = true })
        vim.api.nvim_win_set_cursor(0, prevCursor)
    end
end

vim.keymap.set("n", "<localleader>t", toggle)

-- require("vim._core.ui2").enable {
--   enable = true,
--   msg = { -- Options related to the message module.
--     ---@type 'cmd'|'msg' Default message target, either in the
--     ---cmdline or in a separate ephemeral message window.
--     ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
--     ---or table mapping |ui-messages| kinds and triggers to a target.
--     targets = "cmd",
--     cmd = { -- Options related to messages in the cmdline window.
--       height = 0.5, -- Maximum height while expanded for messages beyond 'cmdheight'.
--     },
--     dialog = { -- Options related to dialog window.
--       height = 0.5, -- Maximum height.
--     },
--     msg = { -- Options related to msg window.
--       height = 0.5, -- Maximum height.
--       timeout = 4000, -- Time a message is visible in the message window.
--     },
--     pager = { -- Options related to message window.
--       height = 0.5, -- Maximum height.
--     },
--   },
-- }

vim.cmd('packadd nvim.undotree')
vim.cmd('packadd nvim.difftool')
-- vim.keymap.set(
--     { 'n', 'x' }, -- trigger it in normal and visual modes
--     'S', -- trigger search on
--     easy_motion,
--     { desc = 'Jump to 2 characters' }
-- )

--
-- local function ripgrep(search)
--   local result = vim.fn.systemlist("rg --vimgrep " .. search)
--   vim.fn.setqflist({}, "r", {
--     title = "Results",
--     lines = result
--   })
--   vim.cmd("copen")
-- end
--
-- vim.api.nvim_create_user_command("Bb", function(args)
--   ripgrep(args.args)
--   end,
--   { nargs = 1 })
