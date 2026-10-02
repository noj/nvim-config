return {
  'lewis6991/gitsigns.nvim',

  config = function ()
    require('gitsigns').setup({
      on_attach = function(bufnr)
        local gs = require('gitsigns')
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map('n', ']h', function() gs.nav_hunk('next') end, "Next hunk")
        map('n', '[h', function() gs.nav_hunk('prev') end, "Prev hunk")
        map('n', '<leader>hs', gs.stage_hunk, "Stage/unstage hunk")
        map('n', '<leader>hr', gs.reset_hunk, "Reset hunk")
        map('v', '<leader>hs', function()
          gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, "Stage selected lines")
        map('v', '<leader>hr', function()
          gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, "Reset selected lines")
        map('n', '<leader>hp', gs.preview_hunk_inline, "Preview hunk")
        map('n', '<leader>hb', function() gs.blame_line({ full = true }) end, "Blame line")
        map({ 'o', 'x' }, 'ih', gs.select_hunk, "Select hunk")
      end,
    })
  end
}
