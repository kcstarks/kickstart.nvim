local M = {
  'supermaven-inc/supermaven-nvim',
  lazy = true,
  event = 'VeryLazy',
}

function M.config()
  local sm = require 'supermaven-nvim'

  -- Initalize plugin in 'disabled' state
  sm.setup {
    disable_inline_completion = false,
    disable_keymaps = false,
    keymaps = {
      accept_suggestion = '<Tab>',
      clear_suggestion = '<C-]>',
      accept_word = '<C-j>',
    },
    log_level = 'info',
    ignore_filetypes = { 'markdown', 'text', 'gitcommit', 'txt', 'vimwiki', 'pandoc', 'org', 'help', 'man', 'bigfile', 'snacks_input', 'snacks_notif' },
    ignore_buftypes = { 'terminal' },
  }

  -- local api = require 'supermaven-nvim.api'
  --   api.stop()
  --
  --   vim.keymap.set('n', '<leader>ait', function()
  --     api.toggle()
  --     vim.notify('Supermaven toggled', vim.log.levels.INFO, { title = 'Supermaven' })
  --   end, { desc = 'Toggle Supermaven' })
  --
  --   vim.keymap.set('n', '<leader>aie', function()
  --     api.start()
  --     vim.notify('Supermaven enabled', vim.log.levels.INFO, { title = 'Supermaven' })
  --   end, { desc = 'Enable Supermaven' })
  --
  --   vim.keymap.set('n', '<leader>aid', function()
  --     api.stop()
  --     vim.notify('Supermaven disabled', vim.log.levels.INFO, { title = 'Supermaven' })
  --   end, { desc = 'Disable Supermaven' })
  --
  --   local cp = require 'supermaven-nvim.completion_preview'
  --   vim.keymap.set('i', '<Tab>', function()
  --     if cp.has_suggestion() then
  --       cp.on_accept_suggestion()
  --       api.stop()
  --       vim.notify('Accepted and disabled Supermaven', vim.log.levels.WARN, { title = 'Supermaven' })
  --     else
  --       vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Tab>', true, false, true), 'i', false)
  --     end
  --   end, { desc = 'Accept Supermaven suggestion and disable' })
end

return M
