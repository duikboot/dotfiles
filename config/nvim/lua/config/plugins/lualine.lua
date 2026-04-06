local vim = vim

local function branchname()
    local branch = vim.fn.FugitiveHead()
    branch = branch:gsub("feature/HELLO.", "")
    if branch and #branch > 0 then
        branch = ' ' .. branch
    end
    if branch:len() >= 50 then
        return branch:sub(1, 50) .. "..."
    end
    return branch
end

return {
    "https://github.com/hoob3rt/lualine.nvim",
    config = function()
        require('lualine').setup({
            sections = {
                lualine_b = { branchname, 'diff', 'searchcount',
                    {
                        'diagnostics',
                        symbols = { error = 'E:', warn = 'W:', info = 'I:', hint = 'H:' }
                    }
                },
            }
        }
        )
    end,
}
