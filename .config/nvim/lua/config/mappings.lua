--------------------------------------------------------------------------------
-- Key-mappings:
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
-- Normal mode keymappings:

-- Better x
vim.keymap.set('n', 'x', [["_x]])

-- Accelerated j/k (display lines)
vim.keymap.set(
  { 'n', 'x' },
  'j',
  '<Plug>(accelerated_jk_gj)',
  { remap = true, desc = 'Down by display line (accelerated)' }
)
vim.keymap.set(
  { 'n', 'x' },
  'k',
  '<Plug>(accelerated_jk_gk)',
  { remap = true, desc = 'Up by display line (accelerated)' }
)

-- grep
vim.keymap.set('n', '<Leader>/', [[:<C-u>Grep<Space>]], { desc = 'Grep' })

-- Yank agent context
vim.keymap.set(
  { 'n', 'x' },
  '<Leader>ay',
  '<Cmd>YankAgentContext<CR>',
  { desc = 'Yank agent context (range)' }
)
vim.keymap.set(
  { 'n', 'x' },
  '<Leader>aY',
  '<Cmd>YankAgentContext!<CR>',
  { desc = 'Yank agent context (file)' }
)

-- cd to git root
vim.keymap.set('n', '<Leader>gt', '<Cmd>CdGitRoot<CR>', { desc = 'cd to git root' })

-- undotree
vim.keymap.set('n', '<Leader>u', '<Cmd>Undotree<CR>', { desc = 'undotree' })

--------------------------------------------------------------------------------
-- Visual mode keymappings:

-- Replace the selection without changing the unnamed register
vim.keymap.set('x', 'p', 'P')

--------------------------------------------------------------------------------
-- Command-line mode keymappings:

-- Next history.
vim.keymap.set('c', '<Down>', function()
  if vim.fn.pumvisible() == 1 then
    return '<Down>'
  end
  return '<C-n>'
end, { expr = true })
vim.keymap.set('c', '<C-n>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-n>'
  end
  return '<Down>'
end, { expr = true })

-- Previous history.
vim.keymap.set('c', '<Up>', function()
  if vim.fn.pumvisible() == 1 then
    return '<Up>'
  end
  return '<C-p>'
end, { expr = true })
vim.keymap.set('c', '<C-p>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-p>'
  end
  return '<Up>'
end, { expr = true })

-- %% -> %:h/
vim.keymap.set('c', '%%', function()
  if vim.fn.getcmdtype() == ':' then
    return vim.fn.expand('%:h') .. '/'
  end
  return '%%'
end, { expr = true })

--------------------------------------------------------------------------------
-- Insert mode keymappings:

vim.keymap.set('i', '<CR>', function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ 'selected' }).selected ~= -1 then
    return '<C-y>'
  end
  return '<CR>'
end, { expr = true })

vim.keymap.set('i', '<Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-n>'
  end
  return '<Tab>'
end, { expr = true })

vim.keymap.set('i', '<S-Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-p>'
  end
  return '<S-Tab>'
end, { expr = true })

--------------------------------------------------------------------------------
-- Terminal keymappings:

vim.keymap.set('t', '<C-w>', [[<C-\><C-n><C-w>]])
