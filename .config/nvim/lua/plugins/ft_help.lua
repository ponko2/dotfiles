return {
  {
    'vim-jp/vimdoc-ja',
    event = 'VeryLazy',
    config = function()
      vim.opt.helplang = { 'ja', 'en' }
    end,
  },
}
