local fs = require('ponko2.fs')

local M = {}

--- Wraps a linter to run in the root that `vim.fs.root()` finds for `markers`.
---@param linter lint.Linter | fun(): lint.Linter
---@param markers string[]
---@return fun(): lint.Linter
function M.apply_for_root(linter, markers)
  return function()
    local resolved = type(linter) == 'function' and linter() or linter --[[@as lint.Linter]]
    return vim.tbl_extend('force', resolved, { cwd = vim.fs.root(0, markers) })
  end
end

--- Wraps a linter to prefer the local .venv binary, using `uv run -m` if available.
---@param linter lint.Linter | fun(): lint.Linter
---@return fun(): lint.Linter
function M.apply_for_venv(linter)
  return function()
    if type(linter) == 'function' then
      ---@type lint.Linter
      linter = linter()
    end
    local cmd = fs.resolve_venv_cmd(linter.cmd, vim.api.nvim_buf_get_name(0))
    if cmd == linter.cmd then
      return linter
    end
    local cwd = vim.fs.root(cmd, '.venv')
    if vim.fn.executable('uv') == 1 then
      return vim.tbl_extend('force', linter, {
        cmd = 'uv',
        args = vim.list_extend({ 'run', '-m', '--no-sync', linter.cmd }, linter.args or {}),
        cwd = cwd,
      })
    end
    return vim.tbl_extend('force', linter, { cmd = cmd, cwd = cwd })
  end
end

return M
