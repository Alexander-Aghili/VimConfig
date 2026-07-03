return {
  {
    "Shatur/neovim-ayu",
    lazy = false,
    priority = 1000,
    config = function()
      vim.o.background = "dark"
      require("ayu").setup({ mirage = false })
      vim.cmd.colorscheme("ayu")
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = {
      options = {
        theme = "ayu_dark",
        globalstatus = true,
        section_separators = "",
        component_separators = "|",
      },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>c", group = "code" },
        { "<leader>s", group = "search / replace" },
        { "<leader>q", group = "session" },
        { "<leader>l", group = "latex (vimtex)" },
      },
    },
  },
}
