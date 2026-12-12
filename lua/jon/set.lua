require('naysayer').setup({
  variant = 'main',
  dark_variant = 'main',
  bold_vert_split = false,
  dim_nc_background = false,
  disable_background = true,
  disable_float_background = true,
  disable_italics = true,
})

-- Neovim sets 'background' from the terminal's colors at startup.
local function applyColorscheme()
  vim.cmd.colorscheme(vim.o.background == "light" and "naysayer-light" or "naysayer")
end
applyColorscheme()
vim.api.nvim_create_autocmd("OptionSet", { pattern = "background", callback = applyColorscheme })
vim.keymap.set("n", "<leader>tb", function()
  vim.o.background = vim.o.background == "light" and "dark" or "light"
end, { desc = "Toggle light/dark colorscheme" })

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.textwidth = 88

vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true

vim.opt.signcolumn = "yes:1"
vim.opt.winborder = "rounded"
vim.opt.pumborder = "rounded"

vim.opt.updatetime = 250

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.cursorline = true

vim.opt.fillchars:append({ diff = " " })

vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 15
vim.opt.sidescroll = 1

vim.opt.wildmode = "noselect:lastused,full"
vim.api.nvim_create_autocmd("CmdlineChanged", {
  pattern = ":",
  callback = function() vim.fn.wildtrigger() end,
})

vim.opt.spell = true
vim.opt.spelloptions = "camel"

vim.opt.wrap = false

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevelstart = 99

vim.opt.grepprg = "rg --vimgrep --smart-case"

-- netrw
vim.g.netrw_winsize = 30
vim.g.netrw_banner = 0

vim.cmd([[ nnoremap <leader>dd :Lexplore %:p:h<CR> ]])
vim.cmd([[ nnoremap <Leader>da :Lexplore<CR>]])

-- auto commands
vim.cmd([[ autocmd FileType yaml setlocal ts=2 sts=2 sw=2 expandtab ]])
vim.cmd([[ autocmd FileType go setlocal ts=4 sts=4 sw=4 noexpandtab ]])

vim.cmd([[ augroup quickfix
autocmd!
autocmd QuickFixCmdPost [^l]* cwindow
autocmd QuickFixCmdPost l* lwindow
augroup END
]])
