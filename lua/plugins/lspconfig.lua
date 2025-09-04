return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPost", "BufWritePost", "BufNewFile" },
  dependencies = {
    "j-hui/fidget.nvim",
    "saghen/blink.cmp",
  },
  opts = {
    servers = {
      lua_ls = {},
    },
  },
  config = function(_, opts)
    vim.diagnostic.config({
      virtual_text = true,
      float = {
        focusable = false,
        style = "minimal",
        border = "rounded",
        source = "always",
        header = "",
        prefix = "",
      },
    })

    local lspconfig = require("lspconfig")
    local cmp = require("blink.cmp")

    for server, config in pairs(opts.servers) do
      config.capabilities = cmp.get_lsp_capabilities(config.capabilities)
      lspconfig[server].setup(config)
    end

    lspconfig["rust_analyzer"].setup({})
  end,
}
