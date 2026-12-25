return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          root_dir = function(bufnr, on_dir)
            on_dir(vim.fs.root(bufnr, { { "tsconfig.json", "jsconfig.json" }, "package.json", ".git" }) or vim.fn.getcwd())
          end,
        },
      },
    },
  },
}
