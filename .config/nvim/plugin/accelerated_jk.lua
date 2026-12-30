if vim.g.loaded_accelerated_jk then
  return
end
vim.g.loaded_accelerated_jk = true

vim.keymap.set({ 'n', 'x' }, '<Plug>(accelerated_jk_j)', function()
  return require('accelerated_jk').motion('j')
end, { expr = true, desc = 'Down (accelerated)' })
vim.keymap.set({ 'n', 'x' }, '<Plug>(accelerated_jk_k)', function()
  return require('accelerated_jk').motion('k')
end, { expr = true, desc = 'Up (accelerated)' })
vim.keymap.set({ 'n', 'x' }, '<Plug>(accelerated_jk_gj)', function()
  return require('accelerated_jk').motion('gj')
end, { expr = true, desc = 'Down by display line (accelerated)' })
vim.keymap.set({ 'n', 'x' }, '<Plug>(accelerated_jk_gk)', function()
  return require('accelerated_jk').motion('gk')
end, { expr = true, desc = 'Up by display line (accelerated)' })
