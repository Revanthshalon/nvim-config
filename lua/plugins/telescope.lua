return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.8",
  cmd = "Telescope",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Telescope Find Files" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Telescope Search String" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Telescope Find Buffers" },
    { "<leader>ld", "<cmd>Telescope diagnostics<cr>", desc = "List Diagnostics" },
    { "<leader>lsd", "<cmd>Telescope lsp_document_symbols<cr>", desc = "List Document Symbols" },
  },
  opts = {},
}
