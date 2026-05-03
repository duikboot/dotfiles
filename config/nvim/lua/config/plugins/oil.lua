return {
    'https://github.com/barrettruth/canola.nvim',
    config = function()
        require('oil').setup(
            {
                columns = { "icon" },
                keymaps = {
                    ["<C-h>"] = false,
                    ["<C-l>"] = false,
                    ["<C-k>"] = false,
                    ["<C-j>"] = false,
                },
                view_options = {
                    show_hidden = true,
                }
            }
        )
    end,
    keys = {
        { '-',
            function()
                require("oil").open()
            end, { desc = "Open Oil" }
        }
    }
}
