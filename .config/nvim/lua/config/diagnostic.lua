--------------------------------------------------------------------------------
-- Diagnostic:
--------------------------------------------------------------------------------

vim.diagnostic.handlers.loclist = {
  ---@param bufnr integer
  ---@param opts { loclist: vim.diagnostic.setloclist.Opts }
  show = function(_, bufnr, _, opts)
    -- Generally don't want it to open on every update
    opts.loclist.open = opts.loclist.open or false
    local winid = vim.fn.win_findbuf(bufnr)[1]
    if winid then
      vim.api.nvim_win_call(winid, function()
        vim.diagnostic.setloclist(opts.loclist)
      end)
    end
  end,
  ---@param bufnr integer
  hide = function(_, bufnr)
    local winid = vim.fn.win_findbuf(bufnr)[1]
    if not winid then
      return
    end
    local opts = vim.diagnostic.config() --[[@as { loclist: true|vim.diagnostic.setloclist.Opts }]]
    -- NOTE: Fall back to the same default title as vim.diagnostic.setloclist()
    -- refs: https://github.com/neovim/neovim/blob/v0.13.0/runtime/lua/vim/diagnostic.lua#L813
    local title = type(opts.loclist) == 'table' and opts.loclist.title or 'Diagnostics'
    -- NOTE: Only refresh this buffer's diagnostics to keep lists from :lvimgrep or other buffers
    local list = vim.fn.getloclist(winid, { title = 0, items = 0 })
    if list.title == title and list.items[1] and list.items[1].bufnr == bufnr then
      vim.api.nvim_win_call(winid, function()
        vim.diagnostic.setloclist({ open = false, title = title })
      end)
    end
  end,
}

vim.diagnostic.config({
  float = {
    source = true,
  },
  jump = {
    ---@param diagnostic? vim.Diagnostic
    ---@param bufnr integer
    on_jump = function(diagnostic, bufnr)
      if not diagnostic then
        return
      end
      vim.diagnostic.open_float({
        bufnr = bufnr,
        scope = 'cursor',
        focus = false,
      })
    end,
  },
  severity_sort = true,
})
