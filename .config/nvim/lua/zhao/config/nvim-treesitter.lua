-- tex: VimTeX provides its own (better) syntax highlighting
local ignored_filetypes = { 'NvimTree', 'lazygit', 'toggleterm', 'lspinfo', 'tex' }

require 'nvim-treesitter'.setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site'
}

require 'nvim-treesitter'.install {
  "astro",
  "bash",
  "c",
  "cpp",
  "css",
  "dart",
  "dockerfile",
  "go",
  "html",
  "java",
  "javascript",
  "json",
  "latex",
  "lua",
  "markdown",
  -- "php",
  "python",
  "regex",
  "rust",
  "scss",
  "sql",
  "typescript",
  "vue",
  "yaml",
}

-- start treesitter for any buffer whose language has an installed parser
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    if vim.tbl_contains(ignored_filetypes, args.match) then return end
    if not pcall(vim.treesitter.start, args.buf) then return end
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldmethod = 'expr'
    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
--
-- require("nvim-treesitter.configs").setup({
--   ensure_installed = {
--   },
--   sync_install = true, -- install languages synchronously (only applied to `ensure_installed`)
--   auto_install = true,
--   ignore_install = ignored_filetypes,
--   highlight = {
--     enable = true,
--     disable = ignored_filetypes,
--     additional_vim_regex_highlighting = false,
--   },
--   rainbow = {
--     enable = true,
--     disable = ignored_filetypes,
--     extended_mode = true, -- Also highlight non-bracket delimiters like html tags, boolean or table: lang -> boolean
--     max_file_lines = nil, -- Do not enable for files with more than n lines, int
--     -- colors = {}, -- table of hex strings
--     -- termcolors = {} -- table of colour name strings
--   },
--   indent = {
--     enable = true,
--     disable = ignored_filetypes,
--   },
--   textobjects = {
--     select = {
--       enable = true,
--       lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
--       disable = ignored_filetypes,
--       keymaps = {
--         ["af"] = { query = "@function.outer", desc = "Select outer part of a function" },
--         ["if"] = { query = "@function.inner", desc = "Select inner part of a function" },
--         ["ac"] = { query = "@class.outer", desc = "Select outer part of a class region" },
--         ["ic"] = { query = "@class.inner", desc = "Select inner part of a class region" },
--         -- You can also use captures from other query groups like `locals.scm`
--         ["as"] = { query = "@scope", query_group = "locals", desc = "Select language scope" },
--         ["al"] = { query = "@loop.outer", desc = "Select outer part of a loop" },
--         ["il"] = { query = "@loop.inner", desc = "Select inner part of a loop" },
--       },
--     },
--   }
-- })
