-- ---------------------------------------------------------------------------
--  UI WINDOW PLUGINS
-- ---------------------------------------------------------------------------

local winpickConfig = require("plugins.rc.ui.config.winpick")

local function wp()
  print(require('window-picker').pick_window())
end

return {
  {
    "gbrlsnchs/winpick.nvim",
    cmd = { "WinPick" },
    keys = {
      { "-", "<cmd>WinPick<CR>", mode = "n" },
    },
    config = function()
      winpickConfig.setup()
    end,
  },
  {
    's1n7ax/nvim-window-picker',
    name = 'window-picker',
    --event = { 'VeryLazy' },
    --version = '2.*',
    cmd = { "NvimWindowPicker" },
    keys = {
      --{ "-", "<Cmd>NvimWindowPicker<CR>", mode = "n" },
      --{ "-", wp, mode = "n" },
    },
    opts = {
      filter_rules = {
        include_current_win = true,
        autoselect_one = false,

        -- filter using buffer options
        bo = {
          -- if the file type is one of following, the window will be ignored
          filetype = { 'neo-tree', "neo-tree-popup", "notify" },
          --filetype = { "neo-tree-popup", "notify" },
          --
          -- if the buffer type is one of following, the window will be ignored
          --buftype = { "quickfix" },
          buftype = { 'terminal', "quickfix" },
        },
      },
      --hint = 'statusline-winbar',
      hint = 'floating-big-letter',
    },
    config = function(_, opts)
      require 'window-picker'.setup(opts)
      vim.api.nvim_create_user_command( "NvimWindowPicker", wp, {})

      local augroup = vim.api.nvim_create_augroup('NeoTreePopup', { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = augroup,
        pattern = {
          "neo-tree-popup",
        },
        callback = function ()
          -- `f` を押した時に出る検索ウィンドウ終了 (ft: 'neo-tree-popup' / bt: 'prompt')
          vim.keymap.set("i", "<ESC>", "<Cmd>quit<CR>", { noremap = true, silent = true, buffer = true })
          vim.keymap.set("n", "q", "<Cmd>quit<CR>",     { noremap = true, silent = true, buffer = true })
        end
      })
    end,
  },
  --{
  --  'ten3roberts/window-picker.nvim',
  --  keys = {
  --    { "-", "<cmd>WindowPick<cr>", mode = "n" },
  --    { "gw", "<cmd>WindowSwap<CR>", mode = "n" },
  --    { "gW", "<cmd>WindowZap<CR>", mode = "n" },
  --  },
  --  opts = {
  --    {
  --      -- Default keys to annotate, keys will be used in order. The default uses the
  --      -- most accessible keys from the home row and then top row.
  --      keys = 'abcdefghijklmnopqrstuvwxyz',
  --      -- Swap windows by holding shift + letter
  --      swap_shift = true,
  --      -- Windows containing filetype to exclude
  --      exclude = {
  --        qf = true,
  --        NvimTree = true,
  --        aerial = true
  --      },
  --      -- Flash the cursor line of the newly focused window for 300ms.
  --      -- Set to 0 or false to disable.
  --      flash_duration = 300,
  --    }
  --  },
  --},
}
