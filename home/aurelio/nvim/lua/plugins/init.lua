local function pack(shorts)
    local plugins = {}
    for _, short in ipairs(shorts) do
        table.insert(plugins, 'https://github.com/' .. short)
    end
    vim.pack.add(plugins, {})
end

pack {
    'nvim-lua/plenary.nvim',
    'neovim/nvim-lspconfig',
    'ibhagwan/fzf-lua',
    'nvim-treesitter/nvim-treesitter',
    'nvim-lualine/lualine.nvim',
    'arkav/lualine-lsp-progress',
    'saghen/blink.cmp',
    'saghen/blink.lib',
    'nvim-mini/mini.icons',
    'stevearc/oil.nvim',
    'wakatime/vim-wakatime',
    'mg979/vim-visual-multi',
    'windwp/nvim-autopairs',
    'akinsho/toggleterm.nvim',
    'akinsho/bufferline.nvim',
    'nvim-tree/nvim-web-devicons',
    'folke/which-key.nvim',
    'lewis6991/gitsigns.nvim',
    'nvimtools/none-ls.nvim',
    'stevearc/aerial.nvim',
    'windwp/nvim-ts-autotag',
    'NeogitOrg/neogit',
    'RRethy/base16-nvim'
}

vim.cmd.packadd("nvim.undotree")

require('plugins.lualine').setup()
require('plugins.bufferline').setup()
require('plugins.treesitter')
require('plugins.lsp')
require('plugins.fzf')
require('plugins.blink')
require('plugins.toggleterm')
require('plugins.whichkey')
require('plugins.nonels')

require('oil').setup {}
require('nvim-autopairs').setup {}
require('aerial').setup {}
require("wakatime").setup { status_bar_enabled = false }
require("nvim-ts-autotag").setup {}
require("neogit").setup {}

vim.g.VM_silent_exit = 1
vim.g.VM_show_warnings = 0
