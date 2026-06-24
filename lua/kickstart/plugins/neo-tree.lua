return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
    'MunifTanjim/nui.nvim',
    -- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
  },
  config = function()
    require('neo-tree').setup({
      close_if_last_window = true,
      popup_border_style = 'rounded',
      enable_git_status = true,
      enable_diagnostics = true,
      default_component_configs = {
        indent = {
          padding = 0,
          with_expanders = true,
          expander_collapsed = '>',
          expander_expanded = 'v',
        },
        icon = {
          folder_closed = '>',
          folder_open = 'v',
          folder_empty = '.',
        },
        modified = {
          symbol = '[+]',
        },
        git_status = {
          symbols = {
            added = '+',
            modified = '~',
            deleted = 'x',
            renamed = 'r',
            untracked = '*',
            ignored = '.',
            unstaged = '!',
            staged = 's',
            conflict = '=',
          },
        },
      },
      window = {
        position = 'left',
        width = 34,
      },
      filesystem = {
        follow_current_file = {
          enabled = true,
          leave_dirs_open = false,
        },
        filtered_items = {
          visible = true,
          show_hidden_count = true,
          hide_dotfiles = false,
          hide_gitignored = true,
          hide_by_name = {
            -- add extension names you want to explicitly exclude
            -- '.git',
            -- '.DS_Store',
            -- 'thumbs.db',
          },
          never_show = {},
        },
      },
    })
    vim.keymap.set('n', '<C-n>', ':Neotree filesystem reveal left<CR>', {})
  end,
}
