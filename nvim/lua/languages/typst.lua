-- for Typst
-- ref: https://myriad-dreamin.github.io/tinymist/frontend/neovim.html
vim.lsp.config.tinymist = {
  cmd = { 'tinymist' },
  filetypes = { 'typst' },
  settings = {
    exportPdf = 'onType',
    semanticTokens = 'disable',
  },
}
vim.lsp.enable({ 'tinymist' })

-- nvim-treesitter (main branch) does not start highlighting automatically,
-- and Neovim has no built-in ftplugin/typst.lua.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'typst',
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

-- for typstyle
require('formatter').setup {
  filetype = {
    typst = {
      function()
        return {
          exe = 'typstyle',
          args = {},
          stdin = true,
        }
      end,
    },
  },
}
