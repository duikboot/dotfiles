local vim = vim
local utils = require("duikboot.utils")

-- =============================================================================
-- Highlight - Current Line (on BufEnter)
-- =============================================================================
local highlight_on_enter = function()
    local lineNum, _ = unpack(vim.api.nvim_win_get_cursor(0))
    local ns = vim.api.nvim_create_namespace("range-highlight")
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
    vim.api.nvim_buf_add_highlight(0, ns, "IncSearch", lineNum - 1, 0, 220)
    vim.defer_fn(function()
        vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
    end, 150)
end

local HighlightOnEnter = vim.api.nvim_create_augroup("HighlightOnEnter", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufRead", "BufWinEnter" }, {
    callback = highlight_on_enter,
    group = HighlightOnEnter
})

-- =============================================================================
-- Highlight - Yank
-- =============================================================================
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- =============================================================================
-- Line Numbers - Relative/Absolute
-- =============================================================================
local buffers_no_numbers = { "neoterm", "terminal", "help" }

local set_relative_number = function()
    if not utils.has_value(buffers_no_numbers, vim.bo.filetype) then
        vim.cmd [[
        set cursorline cursorcolumn relativenumber
        ]]
    end
end

local RelNumber = vim.api.nvim_create_augroup("RelNumber", { clear = true })
vim.api.nvim_create_autocmd({
    "WinEnter",
}, { callback = set_relative_number, group = RelNumber })

local set_absolute_number = function()
    if not utils.has_value(buffers_no_numbers, vim.bo.filetype) then
        vim.cmd [[
        set nocursorline nocursorcolumn norelativenumber
        ]]
    end
end

local AbsNumber = vim.api.nvim_create_augroup("AbsNumber", { clear = true })
vim.api.nvim_create_autocmd({ "WinLeave" }, { callback = set_absolute_number, group = AbsNumber })

-- =============================================================================
-- Prolog / Perl (.pl) files
-- =============================================================================
vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
    pattern = "*.pl",
    callback = function()
        vim.bo.filetype = "prolog"
        function Choose_filetype()
            local filetypes = { "prolog", "perl" }
            -- local choice = vim.fn.input("Choose filetype (1: prolog, 2: perl): ")
            -- if choice == "1" then
            --     vim.bo.filetype = "prolog"
            -- elseif choice == "2" then
            --     vim.bo.filetype = "perl"
            -- else
            --     print("Invalid choice. Defaulting to prolog.")
            --     vim.bo.filetype = "prolog"
            -- end
            vim.ui.select(filetypes, { prompt = "Choose filetype:" }, function(choice)
                if choice == "prolog" then
                    print("Set filetype to prolog")
                    vim.bo.filetype = "prolog"
                elseif choice == "perl" then
                    print("Set filetype to perl")
                    vim.bo.filetype = "perl"
                else
                    print("Invalid choice. Defaulting to prolog.")
                    vim.bo.filetype = "prolog"
                end
            end)
        end

        vim.keymap.set(
            "n",
            "<localleader>ff",
            Choose_filetype,
            { buffer = true, desc = "Choose filetype" }
        )
    end,
})

-- =============================================================================
-- Keymaps on attach to LSP client
-- =============================================================================
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local clients = vim.lsp.get_clients()
        for _, client in ipairs(clients) do
            if client:supports_method("textDocument/formatting") then
                vim.keymap.set("n", "<localleader>r", function()
                    print(client.name)
                    vim.lsp.buf.format()
                    print("Formatted buffer...")
                end, { buffer = args.buf, desc = "[lsp] format" })
            end
            if client:supports_method("textDocument/rangeFormatting") then
                vim.keymap.set("x", "<Localleader>r", function()
                    print(client.name)
                    vim.lsp.buf.format({ bufnr = vim.api.nvim_get_current_buf() })
                    print("Formatted range...")
                end, { buffer = args.bufnr, desc = "[lsp] format" })
            end
        end
    end
})
