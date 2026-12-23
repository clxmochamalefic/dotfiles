-- ---------------------------------------------------------------------------
-- FUNCTIONS: ROOT MARKERS PREFERENCES
-- ---------------------------------------------------------------------------

-- tabel util
local tutil = require("utils.table")

local models = require("const.root_markers.models")

--- 引数で渡された `root_markers` からプロジェクトルートを取得する
--- > `root_markers` が渡されていない場合は
--- > 現在 neovim が参照しているカレントディレクトリを返す
--- @param rm_config? string|string[] root markers
--- @return string|string[]
local function _get_project_root_or_default(rm_config)
  local cwd = vim.fn.getcwd()
  local fs_root = vim.fs.root(0, rm_config)
  local root_markers = fs_root or cwd
  return root_markers
end

--- 引数で渡された 拡張子 からプロジェクトルートの `root_markers` を取得する
--- > 拡張子がヒットしない場合は共通のプロジェクトルートのリストを返す
---
--- @param extstr string extension string
--- @return string[]
local function _generate_root_markers_by_ext(extstr)
  local general_root_markers = models.individual["*"]
  local ext_mapped = models.ext_mapped[extstr]

  if ext_mapped then
    return tutil.flatten(general_root_markers, ext_mapped)
  end

  return general_root_markers
end

local M = {
  get_project_root_or_default = _get_project_root_or_default,
  generate_root_markers_by_ext = _generate_root_markers_by_ext,
}

return M
