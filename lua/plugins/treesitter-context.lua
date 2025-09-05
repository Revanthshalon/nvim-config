return {
  "nvim-treesitter/nvim-treesitter-context",
  event = { "BufReadPost", "BufWritePost", "BufNewFile" },
  opts = {
    enable = true,
    mode = "cursor",
    max_lines = 3,
  },
}
