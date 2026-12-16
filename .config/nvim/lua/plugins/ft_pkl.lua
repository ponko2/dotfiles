return {
  -- NOTE: .pkl を開くたびに nvim-treesitter の全パーサーの更新が走る
  -- refs: https://github.com/apple/pkl-neovim/pull/70
  {
    'apple/pkl-neovim',
    lazy = true,
    ft = 'pkl',
    dependencies = 'nvim-treesitter/nvim-treesitter',
    build = function()
      require('pkl-neovim').init()
    end,
    config = function()
      vim.g.pkl_neovim = {
        start_command = { 'pkl-lsp' },
      }
    end,
  },
}
