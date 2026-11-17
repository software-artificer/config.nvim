-- Map leader key to space
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
-- Disable mouse integration
vim.opt.mouse = ''
-- Prevent NeoVim from changing window sizes when opening a new file
vim.opt.equalalways = true
-- Reserve the space for sign column to avoid layout jumps
vim.opt.signcolumn = 'yes:1'
-- Reserve the space for window bar to avoid layout jumps
vim.opt.winbar = ' '
-- Disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Show line numbers
vim.wo.number = true
-- Make sure that long lines that break are indented appropriately
vim.opt.breakindent = true
-- Display a line break icon
vim.opt.showbreak = '󱞩 '
-- Highlight the line where the cursor is positioned
vim.opt.cursorline = true
-- Use a better fill character for diff views
vim.opt.fillchars = 'diff:'
-- Disable the use of swapfiles
vim.opt.swapfile = false
-- Disable modelines
vim.opt.modeline = false

-- Configure diagnostic options
vim.diagnostic.config({
  severity_sort = true,
  virtual_lines = true,
})

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight the text when it is being yanked',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank({
      higroup = 'TextYank',
      timeout = 250,
    })
  end,
})

vim.api.nvim_create_autocmd('VimResume', {
  desc = 'Check if any buffers were changed outside of NeoVim on resume',
  group = vim.api.nvim_create_augroup(
    'reload-buffer-on-resume',
    { clear = true }
  ),
  callback = function()
    vim.cmd.checktime()
  end,
})

vim.api.nvim_create_augroup('IndentSize', {
  clear = true,
})
