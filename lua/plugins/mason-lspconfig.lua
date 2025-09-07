return {
  "mason-org/mason-lspconfig.nvim",
  opts = {
    ensure_installed = {
      "lua_ls",
      "yamlls",
      "protols",
      "postgres_lsp",
      "ts_ls",
      "tofu_ls",
      "svelte",
      "dockerls",
      "emmet_language_server",
    },
    automatic_enable = true,
  },
}
