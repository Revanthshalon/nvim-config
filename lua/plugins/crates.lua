return {
  "saecki/crates.nvim",
  event = { "BufReadPost", "BufWritePost", "BufNewFile" },
  tag = "stable",
  opts = {
    completion = {
      blink = {
        use_custom_kind = true,
        kind_text = {
          version = "Version",
          feature = "Feature",
        },
        kind_highlight = {
          version = "BlinkCmpKindVersion",
          feature = "BlinkCmpKindFeature",
        },
        kind_icon = {
          version = " ",
          feature = " ",
        },
      },
      crates = {
        enabled = true,
        min_chars = 3,
        max_results = 8,
      },
    },
  },
}
