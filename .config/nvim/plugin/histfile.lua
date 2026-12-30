if vim.g.loaded_histfile then
  return
end
vim.g.loaded_histfile = true
local pattern = {
  '**/.zsh_history',
  '**/.zsh_history.*',
  '**/zsh/history',
  '**/zsh/history.*',
}
local group = vim.api.nvim_create_augroup('histfile', { clear = true })
vim.api.nvim_create_autocmd('BufReadCmd', {
  group = group,
  pattern = pattern,
  ---@param ev { buf: integer }
  callback = function(ev)
    vim.bo[ev.buf].buftype = 'acwrite'
    vim.bo[ev.buf].filetype = 'zsh'
    require('histfile').read(ev.buf)
  end,
})
vim.api.nvim_create_autocmd('BufWriteCmd', {
  group = group,
  pattern = pattern,
  ---@param ev { buf: integer, match: string }
  callback = function(ev)
    require('histfile').write(ev.buf, ev.match)
  end,
})
