vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

-- OPTIONS
require 'options'

-- PLUGINS
require 'plugins'

-- AUTOCMDS
require 'autocmds'

-- KEYMAPS
require('mappings').setup()

-- MISC
vim.diagnostic.config({
    update_in_insert = false,
    severity_sort = true,
    virtual_text = {
        spacing = 4,
        prefix = '●',
        severity_limit = vim.diagnostic.severity.HINT,
    },
    float = { border = "rounded", source = "if_many" },
    jump = { on_jump = vim.diagnostic.open_float }
})

local ok, matugen = pcall(require, 'matugen')
if ok then matugen.setup() end
