return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = { lua = { "stylua" }, sql = { "pg_format" }, rust = { "rustfmt" }, yaml = { "yamlfix" } },
    format_on_save = {
      timeout_ms = 5000,
      async = false,
      lsp_format = "fallback",
    },
  },
}
