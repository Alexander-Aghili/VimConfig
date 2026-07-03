return {
  { "williamboman/mason.nvim", cmd = "Mason", build = ":MasonUpdate", config = true },

  {
    "saghen/blink.cmp",
    version = "*",
    event = "InsertEnter",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "enter",
        ["<Tab>"] = { "fallback" },
        ["<S-Tab>"] = { "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      completion = { documentation = { auto_show = true, auto_show_delay_ms = 200 } },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    opts_extend = { "sources.default" },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      vim.diagnostic.config({
        virtual_text = true,
        severity_sort = true,
        underline = true,
        signs = true,
        float = { border = "rounded", source = true },
      })

      local function diag_jump(dir)
        if vim.diagnostic.jump then
          vim.diagnostic.jump({ count = dir, float = true })
        elseif dir < 0 then
          vim.diagnostic.goto_prev({ float = true })
        else
          vim.diagnostic.goto_next({ float = true })
        end
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(event)
          local tb = require("telescope.builtin")
          local function map(keys, fn, desc)
            vim.keymap.set("n", keys, fn, { buffer = event.buf, desc = "LSP: " .. desc })
          end
          map("gd", tb.lsp_definitions, "Goto definition")
          map("gr", tb.lsp_references, "Goto references")
          map("gi", tb.lsp_implementations, "Goto implementation")
          map("gy", tb.lsp_type_definitions, "Goto type definition")
          map("gD", vim.lsp.buf.declaration, "Goto declaration")
          map("K", vim.lsp.buf.hover, "Hover docs")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("[d", function() diag_jump(-1) end, "Prev diagnostic")
          map("]d", function() diag_jump(1) end, "Next diagnostic")
        end,
      })

      local capabilities = require("blink.cmp").get_lsp_capabilities()

      local servers = {
        lua_ls = { settings = { Lua = { diagnostics = { globals = { "vim" } } } } },
        pyright = {},
        ts_ls = {},
        bashls = {},
      }

      vim.lsp.config("*", { capabilities = capabilities })
      for name, cfg in pairs(servers) do
        if next(cfg) ~= nil then
          vim.lsp.config(name, cfg)
        end
      end

      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = vim.tbl_keys(servers),
        automatic_enable = false,
      })

      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },

  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cf",
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end,
        desc = "Format buffer",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black" },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        sh = { "shfmt" },
      },
      format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
    },
  },
}
