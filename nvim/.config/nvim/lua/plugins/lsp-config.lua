return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "ansiblels",
          "ast_grep",
          "bashls",
          "biome",
          "clangd",
          "cssls",
          "dockerls",
          "gopls",
          "html",
          "htmx",
          "jdtls",
          "jsonls",
          "ltex_plus",
          "lua_ls",
          "pyright",
          "rust_analyzer",
          "sqlls",
          "templ",
          "terraformls",
          "tinymist",
          "ts_ls",
        },
      })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      -- Add this after the capabilities line and before the servers loop
      vim.keymap.set("n", "K", function()
        vim.lsp.buf.hover({ border = "rounded", max_width = 80 })
      end, {})
      local servers = {
        "ansiblels",
        "ast_grep",
        "bashls",
        "biome",
        "clangd",
        "cssls",
        "dockerls",
        "gopls",
        "html",
        "htmx",
        "jdtls",
        "jsonls",
        "ltex_plus",
        "lua_ls",
        "pyright",
        "rust_analyzer",
        "sqlls",
        "templ",
        "terraformls",
        "tinymist",
        "ts_ls",
      }
      for _, srv in ipairs(servers) do
        vim.lsp.config(srv, {
          capabilities = capabilities,
        })
      end

      vim.lsp.enable(servers)

      -- Auto format on save      
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("LspFormatOnSave", { clear = true }),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client:supports_method("textDocument/formatting") then
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = args.buf,
              group = "LspFormatOnSave",
              callback = function()
                vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 2000 })
              end,
            })
          end
        end,
      })

      vim.lsp.config("ltex", {
        cmd_env = {
          JAVA_TOOL_OPTIONS = "-Djdk.xml.totalEntitySizeLimit=0 -Djdk.xml.entityExpansionLimit=0",
        },
        settings = {
          ltex = {
            language = "fr-FR",
          },
        },
      })
      vim.lsp.config("jsonls", {
        filetypes = { "json", "jsonc" },
      })

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
