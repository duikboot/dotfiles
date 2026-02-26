return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        signs = {
            add = { text = '+' },
            --   change = { text = "▎" },
            --   delete = { text = "" },
            --   topdelete = { text = "" },
            --   changedelete = { text = "▎" },
            --   untracked = { text = "▎" },
        },
        on_attach = function(bufnr)
            local gs = package.loaded.gitsigns

            local function map(mode, l, r, opts)
                opts = opts or {}
                opts.buffer = bufnr
                vim.keymap.set(mode, l, r, opts)
            end

            -- Navigation
            map("n", "]h", function() gs.nav_hunk("next") end, { desc = "Next Hunk" })
            map("n", "[h", function() gs.nav_hunk("prev") end, { desc = "Prev Hunk" })

            -- Actions
            -- map("n", "<leader>hs", gs.stage_hunk, { desc = "Stage Hunk" })
            -- map("n", "<leader>hr", gs.reset_hunk, { desc = "Reset Hunk" })
            -- map("v", "<leader>hs", function() gs.stage_hunk { vim.fn.line("."), vim.fn.line("v") } end,
            --     { desc = "Stage Hunk" })
            -- map("v", "<leader>hr", function() gs.reset_hunk { vim.fn.line("."), vim.fn.line("v") } end,
            --     { desc = "Reset Hunk" })
            -- map("n", "<leader>hu", gs.undo_stage_hunk, { desc = "Undo Stage Hunk" })
            -- map("n", "<leader>hp", gs.preview_hunk, { desc = "Preview Hunk" })
            -- map("n", "<leader>hb", function() gs.blame_line { full = true } end, { desc = "Blame Line" })
            -- map("n", "<leader>hd", gs.diffthis, { desc = "Diff This" })
        end,
    },
}
-- return {
--     "https://github.com/lewis6991/gitsigns.nvim",
--     config = function()
--     require('gitsigns').setup {
--         on_attach = function(bufnr)
--             local gs = package.loaded.gitsigns
--
--             local function map(mode, l, r, opts)
--                 opts = opts or {}
--                 opts.buffer = bufnr
--                 vim.keymap.set(mode, l, r, opts)
--             end
--             -- Navigation
--             map('n', ']c', function()
--                 if vim.wo.diff then return ']c' end
--                 vim.schedule(function() gs.next_hunk() end)
--                 return '<Ignore>'
--             end, { expr = true })
--
--             map('n', '[c', function()
--                 if vim.wo.diff then return '[c' end
--                 vim.schedule(function() gs.prev_hunk() end)
--                 return '<Ignore>'
--             end, { expr = true })
--         end,
--
--         signs = {
--             add = {
--                 text = '+',
--             },
--         },
--         diff_opts = { internal = false },
--     }
-- }
