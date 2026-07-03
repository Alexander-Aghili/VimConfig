return {
  {
    "lervag/vimtex",
    lazy = false,
    init = function()
      vim.cmd("filetype plugin indent on")
      vim.cmd("syntax enable")

      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_view_forward_search_on_start = 0

      vim.g.tex_flavor = "latex"
      vim.g.vimtex_quickfix_mode = 0

      vim.g.vimtex_mappings_enabled = 1
      vim.g.vimtex_indent_enabled = 0
      vim.g.vimtex_syntax_enabled = 1

      vim.g.tex_conceal = "abdmg"
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "tex", "plaintex", "latex" },
        callback = function()
          vim.opt_local.conceallevel = 1
        end,
      })
    end,
  },
}
