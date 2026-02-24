return {
  'mrcjkb/rustaceanvim',
  version = '^5', -- Recommended
  lazy = false, -- This plugin is already lazy
  dependencies = {
    'hrsh7th/cmp-nvim-lsp',
  },
  init = function()
    vim.g.rustaceanvim = {
      server = {
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
        default_settings = {
          ['rust-analyzer'] = {
            checkOnSave = true,
            check = {
              command = 'clippy',
              extraArgs = { '--all', '--', '-W', 'clippy::all' },
            },
          },
        },
      },
    }
  end,
}
