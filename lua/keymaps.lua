-- local map = vim.keymap.set
function Map(mode, lhs, rhs, opts)
  local options = { noremap = true, silent = true }
  if opts then
    options = vim.tbl_extend('force', options, opts)
  end
  vim.keymap.set(mode, lhs, rhs, options)
end

Map('n', '<leader>e', ':Ex<CR>', { desc = 'Explore current directory' })
Map('n', '<C-e>', ':Ex', { desc = 'Explore line terminal' })
Map('n', '<A-j>', ':m .+1<CR>==', { desc = 'Move line down' })
Map('n', '<A-k>', ':m .-2<CR>==', { desc = 'Move line up' })
Map('n', '<C-s>', ':w', { desc = 'Save file' })

vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
  callback = function()
    vim.opt.number = false
    vim.opt.relativenumber = false
  end,
})
Map('n', 'glt', ':!', { desc = 'Line terminal' })

Map('n', 'gst', function()
  local dir = vim.fn.expand '%:p:h'
  vim.cmd('cd ' .. dir)
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd 'J'
  vim.api.nvim_win_set_height(0, 15)
  vim.fn.feedkeys 'a'
end, { desc = 'Small terminal' })

--[ APPS ]
Map('n', '<leader>aa', ':Ex C:/Users/Dispatch2/Documents/Automation<CR>', { desc = 'Open Automation' })
