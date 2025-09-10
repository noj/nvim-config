vim.filetype.add({
  pattern = {
    [".*%.docker"] = { "dockerfile" },
  }
})

-- vim.api.nvim_create_autocmd("BufReadPost", {
--   callback = function(args)
--     local path = vim.api.nvim_buf_get_name(args.buf)
--     local ft = vim.bo[args.buf].filetype
--     vim.schedule(function()
--       print("Opened:", string.format("%q", path), "buf", args.buf, "Detected filetype:", ft)
--     end)
--   end,
-- })
