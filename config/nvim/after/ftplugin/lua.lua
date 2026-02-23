-- Add mapping to prevent neovim from mapping to LSP hover
vim.keymap.set('n', 'K', 'K', { buffer = true })
-- Set to :help instead of :Man
vim.opt_local.keywordprg = ':help'
