-- ---------------------------------------------------------------------------
-- TELESCOPE UTILS
-- ---------------------------------------------------------------------------

local rmark = require("const.root_markers")

local myutils = require("utils")
local fsutil = require("utils.fs")
local tutil = require("utils.table")

local M = {
  builtin = nil,
  opts_table = {},
}

--
-- ファイル名と親ディレクトリをタブ区切りで表示する
--
-- @param path string: ファイルパス
--
function M.FileNameFirst(_, path)
  local tail = vim.fs.basename(path)
  local parent = vim.fs.dirname(path)
  if parent == "." then
    return tail
  end
  return string.format("%s\t\t%s", tail, parent)

  --local splitted = myutils.string.split(parent, "/")
  --local reverse = {}
  --for _, v in ipairs(splitted) do
  --  table.insert(reverse, 1, v)
  --end
  --local inversePath = table.concat(reverse, ".")
  --return string.format("%s\t\t%s", tail, inversePath)
end

--
-- telescope.nvim ビルトインを取得する
-- 純粋に毎回 `require` 書くの面倒くさかった
--
function M.GetBuiltin()
  if M.builtin == nil then
    M.builtin = require("telescope.builtin")
  end
  return M.builtin
end

--
-- telescope.nvim ビルトインの `find_files` をコールする
--
function M.CallBuiltinFindFiles()
  M.GetBuiltin().find_files({ cwd = vim.fn.expand('%:p:h') })
end

--
-- telescope.nvim ビルトインの `find_files` をコールする
--
function M.CallBuiltinFindFilesFromProjectRoot()
  local e = fsutil.fileExt()
  local root_markers = rmark:generate_root_markers_by_ext(e)
  local pj_root = rmark:get_project_root_or_default(root_markers)

  M.GetBuiltin().find_files({ cwd = pj_root or vim.fn.expand('%:p:h') })
end

--
-- telescope.nvim ビルトインの `live_grep` をコールする
--
function M.CallBuiltinLiveGrep()
  M.GetBuiltin().live_grep()
end
--
-- telescope.nvim 拡張の `live_grep_args` をコールする
--
function M.CallBuiltinLiveGrepArgs()
  require("telescope").extensions.live_grep_args.live_grep_args()
end

--
-- telescope.nvim ビルトインの `buffer` をコールする
-- bufferの一覧をfzfする
--
function M.CallBuiltinBuffer()
  M.GetBuiltin().buffers()
end

--
-- telescope.nvim 拡張の `help_tags` をコールする
-- vimヘルプをfzfする
--
function M.CallBuiltinHelpTags()
  M.GetBuiltin().help_tags()
end

--
-- telescope.nvim 拡張の `frecency` をコールする
-- 開いた際のバッファのファイルが管理されている `.git` フォルダの位置を親フォルダとしてfzfする
--
function M.CallFrecencyCurrentDir()
  local e = fsutil.fileExt()
  local root_markers = rmark:generate_root_markers_by_ext(e)
  local pj_root = rmark:get_project_root_or_default(root_markers)

  vim.cmd("Telescope frecency workspace=" .. pj_root .. "<CR>")
end


--
-- telescope.nvim ビルトインの `resume` をコールする
-- `Telescope resume`
--
function M.CallBuiltinResume()
  M.GetBuiltin().resume()
  vim.schedule(function()
    vim.cmd("stopinsert")
  end)
end

return M
