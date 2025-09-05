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
      protols = {},
      postgres_lsp = {},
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

    lspconfig["rust_analyzer"].setup({
      settings = {
        ["rust-analyzer"] = {
          check = {
            command = "clippy",
          },
          checkOnSave = true,
          diagnostics = {
            enable = true,
          },
          inlayHints = {
            enable = true,
            parameterHints = true,
            typeHints = true,
            chainingHints = true,
          },
          hover = {
            actions = {
              enable = true,
            },
          },
          cargo = {
            allFeatures = true, -- Enable all features for cargo
          },
          procMacro = {
            enable = true, -- Enable proc-macro support
          },
        },
      },
    })
  end,
}
