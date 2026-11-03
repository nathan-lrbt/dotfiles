return {
  {
    "nvimtools/none-ls.nvim",
    config = function()
      local null_ls = require("null-ls")
      null_ls.setup({
        sources = {
          null_ls.builtins.formatting.mdformat,
          null_ls.builtins.formatting.stylua,
          null_ls.builtins.formatting.black,
          null_ls.builtins.formatting.clang_format,
          null_ls.builtins.formatting.isort,
          null_ls.builtins.diagnostics.mypy,
          null_ls.builtins.formatting.biome,
          null_ls.builtins.formatting.prettierd,
        },
      })
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "tex",
        callback = function()
          vim.bo.formatprg = "latexindent"
        end,
      })
      vim.keymap.set("n", "<leader>gf", function()
        if vim.bo.filetype == "tex" then
          vim.cmd("normal! gggqG")
        else
          vim.lsp.buf.format()
        end
      end, {})
    end,
  },
}
