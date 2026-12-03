-- ---------------------------------------------------------------------------
-- FUNCTIONS: ROOT MARKERS PREFERENCES
-- ---------------------------------------------------------------------------

local dbgutil = require("utils.io")

--- 引数で渡された `root_markers` からプロジェクトルートを取得する
--- > `root_markers` が渡されていない場合は
--- > 現在 neovim が参照しているカレントディレクトリを返す
--- @param rm_config? string|string[] root markers
--- @return string|string[]
local function get_root_markers_or_default(rm_config)
  local root_markers = vim.fs.root(0, rm_config) or vim.fn.getcwd()

  dbgutil.debug_echo("root_markers: " .. vim.inspect(root_markers))
  return root_markers
end

local M = {
  get_root_markers_or_default = get_root_markers_or_default,
}

return M
