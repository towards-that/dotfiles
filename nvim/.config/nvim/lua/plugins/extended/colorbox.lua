return {
  "linrongbin16/colorbox.nvim",
  lazy = false,
  priority = 1000,
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "rktjmp/lush.nvim",
  },
  config = function()
    vim.o.termguicolors = true

    require("colorbox").setup({
      policy = "single",
      timing = "startup",
      background = "dark",
    })
  end,
}
