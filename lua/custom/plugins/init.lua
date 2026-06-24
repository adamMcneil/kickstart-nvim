-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

vim.opt.number = true

vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.laststatus = 3
vim.opt.showtabline = 0
vim.opt.pumblend = 10
vim.opt.winblend = 8
vim.opt.splitkeep = 'screen'
vim.opt.cursorlineopt = 'number,line'
vim.opt.fillchars = {
  eob = ' ',
  fold = ' ',
  foldopen = 'v',
  foldclose = '>',
  foldsep = ' ',
  diff = '/',
}

local autosave_group = vim.api.nvim_create_augroup('custom-autosave', { clear = true })

vim.api.nvim_create_autocmd({ 'InsertLeave', 'BufLeave', 'FocusLost' }, {
  group = autosave_group,
  desc = 'Autosave modified file buffers',
  callback = function(event)
    local bufnr = event.buf
    if not vim.api.nvim_buf_is_valid(bufnr) then
      return
    end

    if vim.bo[bufnr].buftype ~= '' or vim.bo[bufnr].readonly or not vim.bo[bufnr].modifiable then
      return
    end

    if not vim.bo[bufnr].modified or vim.api.nvim_buf_get_name(bufnr) == '' then
      return
    end

    vim.api.nvim_buf_call(bufnr, function()
      vim.cmd 'silent! update'
    end)
  end,
})

vim.keymap.set('n', '<C-k>', '15k', { desc = 'Scroll up and center' })
vim.keymap.set('n', '<C-j>', '15j', { desc = 'Scroll down and center' })
vim.keymap.set('n', '<C-c>', 'ggVGy', { desc = 'Copy file' })
vim.keymap.set('n', '<leader>e', ':Neotree<CR>', { noremap = true, silent = true })
-- vim.keymap.set('n', '<leader>e', ':Explore<CR>', { desc = 'Open explorer' })

return {
  {
    'NeogitOrg/neogit',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope.nvim',
      'sindrets/diffview.nvim',
      'ibhagwan/fzf-lua',
    },
    config = function()
      local neogit = require 'neogit'
      vim.keymap.set('n', '<leader>gg', neogit.open, { desc = 'Open Neogit' })
      neogit.setup {}
    end,
  },
  {
    'github/copilot.vim',
    cmd = 'Copilot', -- Load Copilot only when the 'Copilot' command is invoked
    event = 'InsertEnter', -- Load Copilot when entering insert mode
    config = true, -- Automatically run the default setup
  },
  {
    'azorng/goose.nvim',
    config = function()
      require('goose').setup {}
    end,
    dependencies = {
      'nvim-lua/plenary.nvim',
      {
        'MeanderingProgrammer/render-markdown.nvim',
        opts = {
          anti_conceal = { enabled = false },
        },
      },
    },
  },
}
