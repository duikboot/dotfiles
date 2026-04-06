-- =============================================================================
-- LSP (Language Server Protocol) Configuration
-- =============================================================================
-- This file configures Neovim's built-in LSP client along with the
-- nvim-lspconfig plugin for managing language servers.
--
-- LSP servers and clients communicate which features they support through
-- "capabilities". By default, Neovim supports a subset of the LSP specification.
-- With blink.cmp, Neovim has *more* capabilities which are communicated to LSP
-- servers. See: https://youtu.be/m8C0Cq9Uv9o?t=1275
-- =============================================================================

-- =============================================================================
-- SECTION: Setup and Initialization
-- =============================================================================

local options = { noremap = true, silent = true, buffer = 0 }

require("mason").setup()

-- =============================================================================
-- SECTION: Diagnostic Configuration
-- =============================================================================
-- Configure how diagnostics (errors, warnings, etc.) are displayed in the
-- editor. Diagnostics come from LSP servers and linters.

vim.diagnostic.config({
    underline = false,
    virtual_text = {
        severity = nil,
        source = "if_many",
        format = nil,
    },
    signs = true,
    float = {
        show_header = true,
    },
    severity_sort = true,
    update_in_insert = false,
})

-- =============================================================================
-- SECTION: LSP Capabilities
-- =============================================================================
-- Create capabilities object to pass to language servers. This tells servers
-- what features Neovim supports (e.g., completions, formatting, etc.)

local capabilities = vim.lsp.protocol.make_client_capabilities()

-- =============================================================================
-- SECTION: LSP Attach Keymaps
-- =============================================================================
-- These keymaps are automatically applied when an LSP server attaches to a
-- buffer. The LspAttach autocmd fires when a language server starts working
-- on a file.

vim.api.nvim_create_autocmd("LspAttach", {
    desc = "LSP actions",
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local bufnr = args.buf

        -- Diagnostic navigation
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, options)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, options)
        vim.keymap.set("n", "<leader>dl", vim.diagnostic.setloclist, options)

        -- Code actions (quick fixes, refactorings)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, options)
        vim.keymap.set("v", "<leader>ca", vim.lsp.buf.code_action, options)

        -- Incoming/outgoing calls (experimental)
        vim.keymap.set("n", "<leader>oc", vim.lsp.buf.outgoing_calls, options)
        vim.keymap.set("n", "<leader>ic", vim.lsp.buf.incoming_calls, options)

        -- Hover information and signatures
        vim.keymap.set("n", "<c-K>", vim.lsp.buf.signature_help, options)
        vim.keymap.set("n", "<leader>K", vim.lsp.buf.hover, options)

        -- Rename symbol across the project
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, options)

        -- Type definition (go to type of symbol)
        vim.keymap.set("n", "<leader>td", vim.lsp.buf.type_definition, options)

        -- Symbol navigation
        vim.keymap.set("n", "g0", vim.lsp.buf.document_symbol, options)  -- current file
        vim.keymap.set("n", "gD", vim.lsp.buf.implementation, options)   -- implementations
        vim.keymap.set("n", "gW", vim.lsp.buf.workspace_symbol, options) -- project-wide
        vim.keymap.set("n", "<leader>gd", vim.lsp.buf.declaration, options)
        vim.keymap.set("n", "<c-]>", vim.lsp.buf.definition, options)

        -- Inlay hints toggle
        vim.keymap.set("n", '<leader>th',
            function()
                vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ 0 }), { 0 })
            end, { desc = "Toggle inlay hints" })

        -- Disable formatting capabilities (use external formatters instead)
        client.server_capabilities.document_formatting = false
        client.server_capabilities.document_range_formatting = false

        -- =====================================================================
        -- SECTION: Language-Specific Server Configuration
        -- =====================================================================
        -- Disable certain features for specific language servers that have
        -- known issues or redundant functionality.

        if client.name == "pylsp" or client.name == "ruff" then
            client.server_capabilities.renameProvider = false
            client.server_capabilities.referencesProvider = false
            client.server_capabilities.definitionProvider = false
        end
        if client.name == "basedpyright" then
            client.server_capabilities.hoverProvider = false
        end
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

-- =============================================================================
-- SECTION: Plugin Definitions
-- =============================================================================

return {
    -- ----------------------------------------------------------------------------
    -- Outline.nvim: Displays code structure in a sidebar
    -- ----------------------------------------------------------------------------
    {
        'https://github.com/hedyhli/outline.nvim',
        config = function()
            require("outline").setup({
                symbols = {
                    filter = {
                        python = { "Function", "Class", "Method", "Property" },
                    }
                },
                providers = {
                    lsp = {
                        blacklist_clients = { "pylsp" },
                    }
                },
            })
        end,
        keys = {
            { "<localleader>a", "<cmd>belowright Outline<cr>", desc = "Toggle outline" }
        }
    },

    -- ----------------------------------------------------------------------------
    -- nvim-lspconfig: Manages LSP server configurations
    -- ----------------------------------------------------------------------------
    {
        'https://github.com/neovim/nvim-lspconfig',
        dependencies = { 'saghen/blink.cmp' },
        enabled = true,

        -- =====================================================================
        -- SECTION: Language Server Configurations
        -- =====================================================================
        -- Configure individual language servers using vim.lsp.config().
        -- These settings are specific to each language server.

        -- BasedPyRight: Advanced Python type checker (recommended over pylsp)
        vim.lsp.config('basedpyright', {
            settings = {
                basedpyright = {
                    disableOrganizeImports = true, -- use ruff instead
                    analysis = {
                        typeCheckingMode = "basic",
                        autoImportCompletions = true,
                        autoSearchPaths = true,
                        diagnosticMode = 'openFilesOnly',
                        useLibraryCodeForTypes = true,
                        diagnosticSeverityOvides = {
                            reportAttributeAccessIssue = "warning",
                            reportUnusedImport = "error",
                            reportUnusedFunction = "error",
                            reportUnusedVariable = "information",
                            reportGeneralTypeIssues = "none",
                            reportOptionalMemberAccess = false,
                            reportPrivateImportUsage = false,
                            reportOptionalSubscript = "none",
                            reportIndexIssue = "information",
                            reportAny = false,
                            reportMissingTypeStubs = "none",
                        },
                    }
                },
            },
        }),

        -- PyLS (Python Language Server): Legacy option
        vim.lsp.config('pylsp', {
            settings = {
                pylsp = {
                    plugins = {
                        jedi_completion = { include_params = true },
                        flake8 = {
                            enabled = true,
                            maxLineLength = 90
                        },
                        mccabe = {
                            enabled = true,
                            threshold = 10,
                        },
                        pycodestyle = { enabled = false },
                    },
                },
            },
        }),

        vim.lsp.config('ruff', { -- Ruff: An extremely fast Python linter
            settings = {
                ruff = {
                    line_length = 90,
                    select = {
                        all = true,
                        skip_gitignore = true,
                        extend_skip = true,
                    },
                },
            }
        }),

        -- Bash Language Server: Language server for Bash
        vim.lsp.config('bashls', {
            settings = {
                bashls = {
                    format = {
                        enable = true,
                    },
                },
            },
        }),

        -- Lua LS: Language server for Neovim Lua configuration
        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },
                    hint = {
                        enable = true,
                    },
                    workspace = {
                        checkThirdParty = false
                    },
                },
            },
        }),

        -- =====================================================================
        -- SECTION: Server Registration
        -- =====================================================================
        -- Register which language servers to enable and their capabilities.
        -- Each server receives the capabilities object we created earlier.

        opts = {
            servers = {
                lua_ls = {
                    capabilities = capabilities,
                },
                vimls = {
                    capabilities = capabilities,
                },
                texlab = {
                    capabilities = capabilities,
                },
                docker_compose_language_service = {
                    capabilities = capabilities,
                },
                bashls = {
                    capabilities = capabilities,
                },
                rust_analyzer = {
                    capabilities = capabilities,
                    settings = {
                        check = {
                            command = "clippy",
                        },
                        diagnostics = {
                            enable = true,
                        }
                    },
                },
                pylsp = {
                    capabilities = capabilities,
                },
                basedpyright = {
                    capabilities = capabilities,
                },
                ruff = {
                    capabilities = capabilities,
                }
            }
        },

        -- Enable all configured servers on startup
        config = function(_, ls_servers)
            for server, config in pairs(ls_servers.servers) do
                vim.lsp.enable(server)
            end
        end
    }
}
