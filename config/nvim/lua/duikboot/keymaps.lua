local vim = vim

-- =============================================================================
-- General - Save & Quit
-- =============================================================================
vim.keymap.set("n", "<leader>q", ":q<cr>", { noremap = true, desc = "[Q]uit buffer" })
vim.keymap.set("n", "<leader>w", ":w<cr>", { noremap = true, desc = "[W]rite buffer" })
vim.api.nvim_create_user_command("Q", ":quitall", {})
vim.api.nvim_create_user_command("Vs", ":vs", {})

-- =============================================================================
-- Navigation - Cursor (virtual line movement)
-- =============================================================================
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("v", "k", "gk")
vim.keymap.set("v", "j", "gj")
vim.keymap.set("n", "gj", "j")
vim.keymap.set("n", "gk", "k")
vim.keymap.set("v", "gj", "j")
vim.keymap.set("v", "gk", "k")

-- =============================================================================
-- Navigation - Window (Tmux)
-- =============================================================================
vim.keymap.set("n", "<c-h>", ":TmuxNavigateLeft<cr>")
vim.keymap.set("n", "<c-j>", ":TmuxNavigateDown<cr>")
vim.keymap.set("n", "<c-k>", ":TmuxNavigateUp<cr>")
vim.keymap.set("n", "<c-l>", ":TmuxNavigateRight<cr>")

-- =============================================================================
-- Navigation - Terminal
-- =============================================================================
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h")
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j")
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k")
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l")

-- =============================================================================
-- Buffer Management
-- =============================================================================
vim.keymap.set("n", "<leader>e", ":edit!<cr>")
vim.keymap.set("n", "<c-e>", ":Explore %:p:h<cr>")
vim.keymap.set("n", "<leader>bq", ":bp <BAR> bd #<CR>")
vim.keymap.set("n", "<leader>bd", ":bd<CR>")

-- =============================================================================
-- Quickfix & Location List
-- =============================================================================
vim.keymap.set("n", "<leader>c", ":copen<cr>")
vim.keymap.set("n", "<leader>l", ":lopen<cr>")
vim.keymap.set("n", "<leader>cc", ":wincmd z<Bar>cclose<Bar>lclose<cr>")
vim.keymap.set("n", "<leader>ll", ":lclose<cr>")

-- =============================================================================
-- Text Editing - Case
-- =============================================================================
vim.keymap.set("n", "Y", "y$")
vim.keymap.set("i", "<C-u>", "<esc>mzgUiw`za", { desc = "Uppercase previous word" })
vim.keymap.set("n", "<C-u>", "mzgUiw`za", { desc = "Uppercase word" })

-- =============================================================================
-- Text Editing - Motion
-- =============================================================================
vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "S", "i<cr><esc>^mwgk:silent! s/\\v +$//<cr>:noh<cr>`w")

-- =============================================================================
-- Text Editing - Visual Mode
-- =============================================================================
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- =============================================================================
-- Text Editing - Remove Trailing Whitespace
-- =============================================================================
vim.keymap.set("n", "<leader>S", "mz:%s/\\s\\+$//<cr>:let @/=''<CR>`z")

-- =============================================================================
-- Search - Telescope
-- =============================================================================
vim.keymap.set("n", "<leader>*", function()
    require("telescope.builtin").grep_string { search = vim.fn.expand("<cword>") }
end, { desc = "Search word under cursor" })

vim.keymap.set(
    "x",
    "<leader>*",
    "<cmd> Telescope grep_string <cr>",
    { desc = "Search word under cursor" }
)

-- =============================================================================
-- Search - Diagnostics
-- =============================================================================
vim.keymap.set("n", "<localleader>d", function()
    require("telescope.builtin").diagnostics {}
end, { desc = "[D]iagnostics" })

vim.keymap.set("n", "<leader>dw", function()
    require("diaglist").open_all_diagnostics()
end, { desc = "[D]iagnostics [W]orkspace" })

vim.keymap.set("n", "<leader>df", function()
    require("diaglist").open_buffer_diagnostics()
end, { desc = "[D]iagnostics [F]ile" })

-- =============================================================================
-- Tags
-- =============================================================================
vim.keymap.set("n", "<leader>ts", "<Esc>:tselect<Space>")
vim.keymap.set("n", "<Leader>T", ":vs<CR><c-]>zz")
vim.keymap.set("n", "<leader>t", ":Tags<CR>", { desc = "[T]ags" })

-- Rebuild Ctags
vim.keymap.set("n", "<localleader><cr>",
    ":silent !ctags -R --links=no --exclude=.buildozer --languages=-javascript --languages=-css >/dev/null 2>&1 &<cr>:redraw!<cr>")

-- =============================================================================
-- Telescope / General Search
-- =============================================================================
vim.keymap.set("n", "<leader>n", ":Telekasten<cr>", { desc = "Open [T]telekasten" })

-- =============================================================================
-- File Operations
-- =============================================================================
vim.keymap.set("n", "<leader>gf", ":vertical botright wincmd f<cr>")
vim.keymap.set("n", "<Leader>SS", ":source Session.vim<cr>")

-- =============================================================================
-- Git
-- =============================================================================
vim.keymap.set("n", "<leader>G", ":vertical Git<cr>")

-- =============================================================================
-- Terminal (neoterm)
-- =============================================================================
vim.keymap.set("n", ",t", ":Tnew<cr>")
vim.keymap.set("n", ",tr", ":call neoterm#clear()<cr>")
vim.keymap.set("n", ",tc", ":call neoterm#kill()<cr>")

-- =============================================================================
-- REPL - Vlime (Lisp)
-- =============================================================================
vim.keymap.set("n", "<localleader>c", function()
    vim.cmd("call vlime#plugin#ConnectREPL('127.0.0.1', 4005)")
end)

for i = 0, 9 do
    vim.keymap.set("n", "<localleader>" .. i, function()
        local fold = i
        if fold == 9 then
            fold = 666
        end
        vim.wo.foldlevel = fold
        print("foldlevel = " .. vim.wo.foldlevel)
    end, { desc = "Set foldlevel to " .. i })
end

-- =============================================================================
-- Command Line Mode
-- =============================================================================
vim.keymap.set("c", "<c-a>", "<home>")
vim.keymap.set("c", "<c-e>", "<end>")

-- =============================================================================
-- JSON Formatting
-- =============================================================================
vim.keymap.set("n", "<localleader>j", ":%!python -m json.tool<cr>", { desc = "Format [J]son" })

-- =============================================================================
-- Vimux / REPL
-- =============================================================================
vim.keymap.set("n", ",ts", "mzvip:TREPLSendSelection<cr>`z")
vim.keymap.set("n", ",tf", "mzva(:TREPLSendSelection<cr>`z")
vim.keymap.set("n", ",ta", "mzvaw:TREPLSendSelection<cr>`z")
vim.keymap.set("v", ",tv", ":TREPLSendSelection<cr>")
vim.keymap.set("n", ",tl", ":TREPLSendLine<cr>")
