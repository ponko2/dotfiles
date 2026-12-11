--------------------------------------------------------------------------------
-- Diagnostic:
--------------------------------------------------------------------------------

vim.diagnostic.handlers.loclist = {
  ---@param bufnr integer
  ---@param opts { loclist: vim.diagnostic.setloclist.Opts }
  show = function(_, bufnr, _, opts)
    if vim.bo.buftype ~= '' then
      return
    end
    -- Generally don't want it to open on every update
    opts.loclist.open = opts.loclist.open or false
    local winid = vim.fn.win_findbuf(bufnr)[1]
    if winid then
      vim.api.nvim_win_call(winid, function()
        vim.diagnostic.setloclist(opts.loclist)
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
