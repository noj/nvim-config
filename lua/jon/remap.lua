vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Open file exporer" })

-- moves block of text in visual mode with J and K:
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- quickfix navigation
vim.keymap.set("n", "<A-j>", "<cmd>cnext<CR>zz", { desc = "Quickfix next" })
vim.keymap.set("n", "<A-k>", "<cmd>cprev<CR>zz", { desc = "Quickfix prev" })

-- Neomake
vim.keymap.set("n", "<leader>m", ":make!<CR>", { desc = "Run make" })

-- nvim-tree
vim.keymap.set("n", "<leader>tf", ":NvimTreeToggle<CR>", { desc = "Toggle nvim tree" })

vim.keymap.set("n", "<leader>A", ":ClangdSwitchSourceHeader<CR>", { desc = "Toggle header/source files" })

vim.keymap.set('n', '<leader>td', function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { silent = true, noremap = true, desc = "Toggle diagnostics" })

-- Diagnostics list (replaces trouble.nvim): all buffers' diagnostics in quickfix
vim.keymap.set("n", "<leader>tt", function()
  if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
    vim.cmd.cclose()
  else
    vim.diagnostic.setqflist({ title = "Diagnostics" })
  end
end, { desc = "Toggle diagnostics list" })
vim.keymap.set("n", "]t", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Next diagnostic" })
vim.keymap.set("n", "[t", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Prev diagnostic" })

-- TreeWalker
-- movement
vim.keymap.set({ 'n', 'v' }, '<C-k>', '<cmd>Treewalker Up<cr>', { silent = true })
vim.keymap.set({ 'n', 'v' }, '<C-j>', '<cmd>Treewalker Down<cr>', { silent = true })
vim.keymap.set({ 'n', 'v' }, '<C-h>', '<cmd>Treewalker Left<cr>', { silent = true })
vim.keymap.set({ 'n', 'v' }, '<C-l>', '<cmd>Treewalker Right<cr>', { silent = true })

-- swapping
vim.keymap.set('n', '<C-S-k>', '<cmd>Treewalker SwapUp<cr>', { silent = true })
vim.keymap.set('n', '<C-S-j>', '<cmd>Treewalker SwapDown<cr>', { silent = true })
vim.keymap.set('n', '<C-S-h>', '<cmd>Treewalker SwapLeft<cr>', { silent = true })
vim.keymap.set('n', '<C-S-l>', '<cmd>Treewalker SwapRight<cr>', { silent = true })

-- Quick current-word-under-cursor highlighting toggle, toggle via space bar
vim.keymap.set("n", " ", "", {
  callback = function()
    local current_word = vim.call('expand', '<cword>')

    if vim.o.hlsearch then
      -- if new word, we should clear and highlight again
      local pattern = '^\\<' .. current_word .. '\\>$'
      if string.match(vim.fn.getreg('/'), pattern) then
        -- not a new word, just turn highlighting off
        vim.o.hlsearch = false
        return
      end
    end

    vim.fn.setreg('/', '\\<' .. current_word .. '\\>')
    vim.o.hlsearch = true
  end,
  noremap = true,
  silent = true,
  desc = "Toggle highlighting current word under cursor",
})
