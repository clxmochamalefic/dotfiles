-- ---------------------------------------------------------------------------
-- DAP (debug adapter protocol) CONFIGS
-- ---------------------------------------------------------------------------
require('plugins.rc.lsp.dap.config.adapter._types')

local _fs = require('utils.fs')
local _table = require('utils.table')

local adapter_dir = 'plugins.rc.lsp.dap.config.adapter.'

--local cs = require(adapter_dir .. 'csharp')
local netcoredbg = require(adapter_dir .. 'netcoredbg')
--local java = require(adapter_dir .. 'java')
--local cpptools = require(adapter_dir .. 'cpptools')
local codelldb = require(adapter_dir .. 'codelldb')
local phpdap = require(adapter_dir .. 'php_debug_adapter')

local adapter_list = {}
local ft_config_list = {}

---
--- 実行ファイルが存在するアダプタだけ登録し、filetypeごとの設定もマージする
---
--- @param adapter my_adapter_config
---
local function register(adapter)
  local adapter_name            = adapter.name
  local adapter_config          = adapter.adapter_config
  local adapter_executable_path = adapter.executable_path

  local inserted = _table.insert_when(
    adapter_list,
    adapter_name,
    adapter_config,
    _fs.exists(adapter_executable_path)
  )
  if inserted then
    for ft, config in pairs(adapter.ft_config) do
      ft_config_list[ft] = config
    end
  else
    vim.print('[DAP]: ' .. adapter_name .. ' executable path is not found: ' .. adapter_executable_path)
  end
end

-- C/C++
register(codelldb)
-- php
register(phpdap)
-- C#
register(netcoredbg)

local M = {
  adapter_list = adapter_list,
  ft_config_list = ft_config_list,
  lang = vim.tbl_keys(ft_config_list),
}

return M
