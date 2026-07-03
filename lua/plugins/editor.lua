return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")

      local ensure = {
        "lua", "vim", "vimdoc", "query", "bash", "python",
        "javascript", "typescript", "tsx", "json", "yaml",
        "html", "css", "markdown", "markdown_inline",
        "go", "rust", "c", "gitcommit", "diff",
      }

      local ok, cfg = pcall(require, "nvim-treesitter.config")
      local installed = ok and cfg.get_installed() or {}
      local to_install = vim.tbl_filter(function(p)
        return not vim.tbl_contains(installed, p)
      end, ensure)
      if #to_install > 0 then
        ts.install(to_install)
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("ts_start", { clear = true }),
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf)
        end,
      })

      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) then
          pcall(vim.treesitter.start, buf)
        end
      end
    end,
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
