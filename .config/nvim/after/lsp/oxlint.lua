local fs = require('ponko2.fs')

---@param source string?
---@return string
local function resolve_cmd(source)
  return fs.resolve_node_cmd('oxlint', source)
end

---@type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = resolve_cmd((config or {}).root_dir)
    return vim.lsp.rpc.start({ cmd, '--lsp' }, dispatchers, {
      cwd = config.cmd_cwd or config.root_dir,
      env = config.cmd_env,
      detached = config.detached,
    })
  end,
  root_dir = function(bufnr, on_dir)
    local root_markers = {
      '.oxlintrc.json',
      '.oxlintrc.jsonc',
      'oxlint.config.ts',
      fs.file_contains_any({ 'vite.config.js', 'vite.config.ts' }, { 'vite%-plus' }),
      fs.file_contains_any({ 'package.json', 'package.json5' }, { 'oxlint', 'vite%-plus' }),
    }
    local root = vim.fs.root(bufnr, root_markers)
    if root and vim.fn.executable(resolve_cmd(root)) == 1 then
      on_dir(root)
    end
  end,
}
