-- Needs to be set before loading lazy:
vim.g.mapleader = ","

require("jon.lazy_init")
require("jon.set")
require("jon.remap")

local jon_group = vim.api.nvim_create_augroup('jon', {})
local autocmd = vim.api.nvim_create_autocmd

autocmd({ "BufWritePre" }, {
  group = jon_group,
  pattern = "*",
  callback = function()
    if vim.bo.filetype == "markdown" or vim.bo.filetype == "diff" then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = jon_group,
  command = "silent! checktime",
})

autocmd('LspAttach', {
  group = jon_group,
  callback = function(e)
    vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, { buffer = e.buf, desc = "Goto definition" })
    vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, { buffer = e.buf, desc = "Hover info" })
    vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end,
      { buffer = e.buf, desc = "Workspace symbol" })
    vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end,
      { buffer = e.buf, desc = "Diagnostic open float" })
    vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end,
      { buffer = e.buf, desc = "LSP code action" })
    vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end,
      { buffer = e.buf, desc = "LSP references" })
    vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, { buffer = e.buf, desc = "LSP rename" })
    vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, { buffer = e.buf, desc = "Signature help" })
  end
})

-- LSP progress as native progress messages (replaces fidget.nvim).
-- Shows in the default statusline and as a terminal progress bar.
autocmd("LspProgress", {
  group = jon_group,
  callback = function(ev)
    local value = ev.data.params.value
    if type(value) ~= "table" then
      return
    end
    vim.api.nvim_echo({ { value.message or "done" } }, false, {
      id = "lsp." .. ev.data.client_id .. "." .. tostring(ev.data.params.token),
      kind = "progress",
      source = "vim.lsp",
      title = value.title,
      status = value.kind ~= "end" and "running" or "success",
      percent = value.percentage,
    })
  end,
})

vim.g.rustfmt_autosave = 1

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.lsp.inlay_hint.enable(false, { bufnr = args.buf })
  end,
})
