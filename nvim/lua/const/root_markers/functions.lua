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
local function get_project_root_or_default(rm_config)
  local cwd = vim.fn.getcwd()
  local fs_root = vim.fs.root(0, rm_config)
  local root_markers = fs_root or cwd
  vim.print("===== const.root_markers.functions.get_project_root_or_default() ===== ")
  vim.print("   rm_config: " .. vim.inspect(rm_config))
  vim.print("         cwd: " .. cwd)
  vim.print("     fs_root: " .. vim.inspect(fs_root))
  vim.print("root_markers: " .. vim.inspect(root_markers))
  return root_markers
end

--- 引数で渡された 拡張子 からプロジェクトルートの `root_markers` を取得する
--- > 拡張子がヒットしない場合は共通のプロジェクトルートのリストを返す
---
--- @param extstr string extension string
--- @return string[]
local function generate_root_markers_by_ext(extstr)
  local general_root_markers = models.individual["*"]
  local ext_mapped = models.ext_mapped[extstr]

  if ext_mapped then
    return tutil.flatten(general_root_markers, ext_mapped)
  end

  return general_root_markers
end

local M = {
  get_project_root_or_default = get_project_root_or_default,
  generate_root_markers_by_ext = generate_root_markers_by_ext,
}

return M
