local config = function()
    vim.lsp.config('lua_ls', {
        settings = {
            Lua = {
                diagnostics = {
                    globals = "vim"
                },
                workspace = {
                    checkThirdParty = false,
                    library = { vim.env.VIMRUNTIME }
                },
                runtime = { version = "LuaJIT" }
            }
        }
    })
    vim.lsp.enable("lua_ls")
    vim.lsp.enable("zls")
    vim.lsp.enable("clangd")
    vim.lsp.enable("pyright")
    vim.lsp.enable("lemminx")
    vim.keymap.set('n', '<F2>', function() vim.lsp.buf.rename() end)
    vim.keymap.set('n', '<F3>', function() vim.lsp.buf.definition() end)
    vim.keymap.set('n', '<F4>', function() vim.lsp.buf.implementation() end)
    vim.keymap.set('n', 'gd',   function() vim.lsp.buf.definition() end)
    vim.keymap.set('n', 'gi',   function() vim.lsp.buf.implementation() end)
end

return config
