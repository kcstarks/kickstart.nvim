return {
  {
    'diegoandino/nvim-liveserver',
    cmd = { 'LiveServer', 'LiveServerStart', 'LiveServerStop' },
    config = function()
      require('nvim-liveserver').setup {
        port = 8080,
        browser_command = 'chrome',
        quiet = false,
        no_css_inject = false,
        open_cmd = 'tabedit',
        root_dir = vim.fn.getcwd(),
        filetypes = { 'html', 'css', 'js', 'php', 'md', 'vue' },
        ignore_dirs = { 'node_modules' },
        auto_start = true,
        log_level = 'info',
        log_file = vim.fn.stdpath 'cache' .. '/nvim-liveserver.log',
      }
    end,
  },
}
