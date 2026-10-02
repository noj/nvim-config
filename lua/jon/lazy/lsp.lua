local FormatOnSave = {
  clangd = true,
  ruff = true,
  rust_analyzer = true,
  zls = true,
  lua_ls = true,
}

return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-cmdline",
    "hrsh7th/nvim-cmp",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "j-hui/fidget.nvim",
  },

  config = function()
    local cmp = require("cmp")

    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.lsp.config("zls", {
      root_markers = { ".git", "build.zig", "zls.json" },
      settings = {
        zls = {
          enable_inlay_hints = true,
          enable_snippets = true,
          warn_style = true,
        },
      },
    })
    vim.g.zig_fmt_parse_errors = 0
    vim.g.zig_fmt_autosave = 0

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "Lua 5.1" },
          diagnostics = {
            globals = { "bit", "vim", "it", "describe", "before_each", "after_each" },
          }
        }
      }
    })

    require("fidget").setup({})
    require("mason").setup()
    -- mason-lspconfig v2 calls vim.lsp.enable() for every installed server.
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "rust_analyzer",
        "gopls",
        "clangd",
        "ruff",
        "pyright",
        "vtsls",
        "svelte",
        "yamlls",
      },
    })

    local format_group = vim.api.nvim_create_augroup("LspFormatting", {})
    vim.api.nvim_create_autocmd("LspAttach", {
      group = format_group,
      callback = function(e)
        local client = assert(vim.lsp.get_client_by_id(e.data.client_id))
        if not FormatOnSave[client.name]
            or not client:supports_method("textDocument/formatting") then
          return
        end
        vim.api.nvim_clear_autocmds({ group = format_group, buffer = e.buf })
        vim.api.nvim_create_autocmd("BufWritePre", {
          group = format_group,
          buffer = e.buf,
          callback = function()
            vim.lsp.buf.format({ bufnr = e.buf, id = client.id })
          end,
        })
      end,
    })

    local cmp_select = { behavior = cmp.SelectBehavior.Select }

    cmp.setup({
      snippet = {
        expand = function(args)
          require("luasnip").lsp_expand(args.body) -- For `luasnip` users.
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
        ["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
        ["<cr>"] = cmp.mapping.confirm({ select = true }),
        ["<C-y>"] = cmp.mapping.complete(),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" }, -- For luasnip users.
      }, {
        { name = "buffer" },
      })
    })

    vim.diagnostic.config({
      -- update_in_insert = true,
      virtual_lines = { current_line = true },
      float = {
        focusable = false,
        style = "minimal",
        border = "rounded",
        source = true,
        header = "",
        prefix = "",
      },
    })
  end
}
