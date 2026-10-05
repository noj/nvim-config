return {
  {
    "romus204/tree-sitter-manager.nvim",
    opts = function(_, opts)
      -- Parsers checked by go.nvim's :checkhealth (go is required, the rest optional)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, {
        "go", "gomod", "gosum", "gowork", "gotmpl", "sql", "json", "comment",
      })
    end,
  },
  {
    "ray-x/go.nvim",

    config = function()
      require("go").setup({
        textobjects = false,
      })

      local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function()
          require("go.format").goimport()
        end,
        group = format_sync_grp,
      })
    end
  },
}
