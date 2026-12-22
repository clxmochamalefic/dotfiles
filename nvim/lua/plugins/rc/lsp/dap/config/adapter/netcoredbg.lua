-- ---------------------------------------------------------------------------
-- DAP - netcoredbg (C#) CONFIGS
-- ---------------------------------------------------------------------------
require('plugins.rc.lsp.dap.config.adapter._types')

--- DAPのアダプタ用のユーティリティ
local adaptutil = require('plugins.rc.lsp.dap.config.adapter._utils')

--- 自前実装のneovimのユーティリティのうち、OS環境のもの
local envutil = require('utils.env')

local dap_name = 'netcoredbg'
-- Mason v2.0 or higher required
-- https://zenn.dev/ousttrue/articles/164f94e5b4fd08
local executable_path = vim.fn.exepath(dap_name)

local config = {
  {
    name = 'Launch - netcoredbg',

    -- dap.adapters に登録するアダプタ名
    type = dap_name,

    -- デバッグ対象のDLLを起動する
    request = 'launch',

    -- デバッグ対象のDLLを指定する
    program = function()
      local path = envutil.join_path(
        vim.fn.getcwd(),
        'bin',
        'Debug'
      )

      return vim.fn.input('Path to dll: ', path .. '/', 'file')
    end,

    -- 作業ディレクトリ
    cwd = '${workspaceFolder}',

    -- エントリーポイントで停止しない
    stopAtEntry = false,
  }
}

local ft_list = {
  'cs',
  'cshtml',
  'vb',
}

--- @type my_adapter_config
local M = {
  executable_path = executable_path,
  name = dap_name,

  ft = ft_list,

  adapter_config = {
    type = 'executable',

    -- Masonでインストールされたnetcoredbg
    command = executable_path,

    -- VSCode互換のDAPプロトコルを使用
    args = { '--interpreter=vscode' },
  },

  ft_config = adaptutil.make_ft_config_table(ft_list, config),
}

return M
