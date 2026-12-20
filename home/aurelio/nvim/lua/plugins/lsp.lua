local lang_servers = require('plugins.servers')

vim.lsp.config('*', {
    on_init = function(client, _)
        -- if client.supports_method("textDocument/semanticTokens") then
        client.server_capabilities.semanticTokensProvider = nil
        -- end
    end,
    capabilities = vim.lsp.protocol.make_client_capabilities()
})

vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            runtime = { version = 'LuaJIT' },
            workspace = {
                checkThirdParty = false,
                library = {
                    vim.env.VIMRUNTIME,
                    '${3rd}/love2d/library',
                    "/usr/share/hypr/stubs"
                }
            }
        }
    }
})

vim.lsp.config("texlab", {
    settings = {
        texlab = {
            build = {
                onSave = true,
            },
            forwardSearch = {
                executable = "zathura",
                args = { "--synctex-forward", "%l:1:%f", "%p" }
            },
        }
    }
})


local vue_language_server_path = '/home/aurelio/.cache/.bun/bin/vue-language-server'
local tsserver_filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' }
local vue_plugin = {
    name = '@vue/typescript-plugin',
    location = vue_language_server_path,
    languages = { 'vue' },
    configNamespace = 'typescript',
}
local vtsls_config = {
    settings = {
        vtsls = {
            tsserver = {
                globalPlugins = {
                    vue_plugin,
                },
            },
        },
    },
    filetypes = tsserver_filetypes,
}

local vue_ls_config = {}

vim.lsp.config("vtsls", vtsls_config)
vim.lsp.config("vue_ls", vue_ls_config)

for _, ls in ipairs(lang_servers) do
    vim.lsp.enable(ls)
end
