return {
  {
    "folke/trouble.nvim",
    config = function()
      require("trouble").setup({})

      vim.keymap.set("n", "<leader>tt", function()
        require("trouble").toggle("diagnostics")
      end, { desc = "Toggle trouble" })

      vim.keymap.set("n", "]t", function()
        require("trouble").next({ mode = "diagnostics", skip_groups = true, jump = true })
      end, { desc = "Next trouble" })

      vim.keymap.set("n", "[t", function()
        require("trouble").prev({ mode = "diagnostics", skip_groups = true, jump = true })
      end, { desc = "Prev trouble" })
    end
  },
}
