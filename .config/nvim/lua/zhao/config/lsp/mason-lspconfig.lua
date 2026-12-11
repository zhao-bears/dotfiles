-- Neovim 0.11+ LSP setup: configure servers with vim.lsp.config(), and let
-- mason-lspconfig (v2) install them and call vim.lsp.enable() for us.
-- (mason-lspconfig v2 no longer supports setup handlers, so per-server
-- settings must go through vim.lsp.config directly.)
local mason_lspconfig = require("mason-lspconfig")
local lsp = require("zhao.config.lsp")

local servers = {
  "arduino_language_server",
  "astro",
  "bashls",
  "clangd", -- C/C++
  "cssls",
  "dockerls",
  "gopls",
  "harper_ls", -- grammar
  "html",
  "jsonls",
  "jdtls",
  "ts_ls",
  "lua_ls",
  "pyright",
  "ruff",
  "rust_analyzer", -- installed only; started by rustaceanvim (see below)
  "marksman",      -- Markdown
  "tailwindcss",
  "texlab",
  "vue_ls",        -- replaces the deprecated vuels/volar
  "lemminx",       -- XML
  "yamlls",
}

-- disable formatting to use conform/none-ls instead
local no_format = function(client, bufnr)
  client.server_capabilities.documentFormattingProvider = false
  client.server_capabilities.documentRangeFormattingProvider = false
  lsp.on_attach(client, bufnr)
end

-- defaults for every server
vim.lsp.config("*", {
  on_attach = lsp.on_attach,
  capabilities = lsp.capabilities,
})

vim.lsp.config("jdtls", {
  root_markers = { "pom.xml", "build.gradle", ".git" },
})

vim.lsp.config("clangd", {
  cmd = { "clangd", "--background-index", "--clang-tidy" },
})

vim.lsp.config("vue_ls", { on_attach = no_format })

-- vue_ls (v3+) delegates TypeScript in .vue files to ts_ls via this plugin
-- https://github.com/vuejs/language-tools/wiki/Neovim
vim.lsp.config("ts_ls", {
  init_options = {
    plugins = {
      {
        name = "@vue/typescript-plugin",
        location = vim.fn.stdpath("data")
            .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
        languages = { "vue" },
      },
    },
  },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
})
vim.lsp.config("html", { on_attach = no_format })

vim.lsp.config("ruff", {
  capabilities = {
    general = {
      -- https://github.com/astral-sh/ruff/issues/14483#issuecomment-2526717736
      positionEncodings = { "utf-16" },
    },
  },
})

vim.lsp.config("harper_ls", {
  settings = {
    ["harper-ls"] = {
      userDictPath = vim.fn.expand("~/dict.txt"),
    },
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath("config") .. "/lua",
        },
      },
    },
  },
})

-- Find more schemas here: https://www.schemastore.org/json/
vim.lsp.config("jsonls", {
  on_attach = no_format,
  settings = {
    json = {
      validate = { enable = true },
      schemas = {
        {
          description = "Schema for CMake Presets",
          fileMatch = { "CMakePresets.json", "CMakeUserPresets.json" },
          url = "https://raw.githubusercontent.com/Kitware/CMake/master/Help/manual/presets/schema.json",
        },
        {
          description = "LLVM compilation database",
          fileMatch = { "compile_commands.json" },
          url = "https://json.schemastore.org/compile-commands.json",
        },
        {
          description = "Config file for Command Task Runner",
          fileMatch = { "commands.json" },
          url = "https://json.schemastore.org/commands.json",
        },
        {
          description = "Json schema for properties json file for a GitHub Workflow template",
          fileMatch = { ".github/workflow-templates/**.properties.json" },
          url = "https://json.schemastore.org/github-workflow-template-properties.json",
        },
        {
          description = "JSON schema for Visual Studio component configuration files",
          fileMatch = { "*.vsconfig" },
          url = "https://json.schemastore.org/vsconfig.json",
        },
      },
    },
  },
})

mason_lspconfig.setup({
  ensure_installed = servers,
  -- rustaceanvim starts rust-analyzer itself; enabling it here too would
  -- spawn a second, conflicting client
  automatic_enable = { exclude = { "rust_analyzer" } },
})
