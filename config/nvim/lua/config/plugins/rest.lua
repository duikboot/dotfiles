return {
    "https://github.com/rest-nvim/rest.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            table.insert(opts.ensure_installed, "http")
            require("telescope").load_extension("rest")
        end,-- first load extension
        -- then use it, you can also use the `:Telescope rest select_env` command
        -- require("telescope").extensions.rest.select_env()
    },
    vim.keymap.set("n", "<leader>RR", "<cmd>Rest run<cr>", { desc = "Send current line or selection to REST client." }),
    vim.keymap.set("n", "<leader>Re", "<cmd>Telescope rest select_env<cr>", { desc = "Select REST environment." }),
}
