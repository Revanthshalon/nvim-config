return {
  "mason-org/mason-lspconfig.nvim",
  opts = {
    ensure_installed = { "lua_ls", "yamlls", "protols", "postgres_lsp" },
    automatic_enable = true,
  },
}
