local vue_language_server_path = vim.uv.fs_realpath(
  vim.fs.joinpath(vim.fs.dirname(vim.fn.exepath('vue-language-server')), '../@vue/language-server')
)

---@type vim.lsp.Config
return {
  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
    'vue',
  },
  ---@type lspconfig.settings.vtsls
  settings = {
    vtsls = {
      autoUseWorkspaceTsdk = true,
      tsserver = {
        globalPlugins = vue_language_server_path and {
          {
            name = '@vue/typescript-plugin',
            location = vue_language_server_path,
            languages = { 'vue' },
            configNamespace = 'typescript',
            enableForWorkspaceTypeScriptVersions = true,
          },
        } or {},
      },
    },
  },
}
