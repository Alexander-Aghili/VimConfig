return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    main = "nvim-treesitter.configs",
    opts = {
      ensure_installed = {
        "lua", "vim", "vimdoc", "bash", "python",
        "javascript", "typescript", "tsx", "json", "yaml",
        "html", "css", "markdown", "markdown_inline",
        "go", "rust", "c", "gitcommit", "diff",
      },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<CR>",
          node_incremental = "<CR>",
          node_decremental = "<BS>",
        },
      },
    },
  },

  { "kylechui/nvim-surround", event = "VeryLazy", config = true },

  { "windwp/nvim-autopairs", event = "InsertEnter", config = true },

  { "echasnovski/mini.ai", event = "VeryLazy", config = true },

  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    keys = {
      { "-", "<cmd>Oil<CR>", desc = "Open parent dir (oil)" },
    },
    opts = {
      view_options = { show_hidden = true },
    },
  },
}
