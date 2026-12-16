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
    --- Each marker is tried depth-first (all ancestors before next marker),
    --- matching the behavior of `root_markers` in vim.lsp.start().
    --- refs: https://github.com/neovim/neovim/blob/v0.13.0/runtime/lua/vim/lsp.lua#L760
    local root_markers = {
      '.oxlintrc.json',
      '.oxlintrc.jsonc',
      'oxlint.config.ts',
      fs.file_contains_any({ 'vite.config.js', 'vite.config.ts' }, { 'vite%-plus' }),
      fs.file_contains_any({ 'package.json', 'package.json5' }, { 'oxlint', 'vite%-plus' }),
    }
    for _, marker in ipairs(root_markers) do
      local root = vim.fs.root(bufnr, marker)
      if root then
        if vim.fn.executable(resolve_cmd(root)) == 1 then
          on_dir(root)
        end
        return
      end
    end
  end,
}
