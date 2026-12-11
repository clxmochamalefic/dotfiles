-- ---------------------------------------------------------------------------
-- COMMAND: YANK FILESYSTEM INFO
-- ---------------------------------------------------------------------------

local fsutil = require("utils.fs")
local rmark = require("const.root_markers")

local function execNotify(v, target_name)
  vim.notify('Copied ' .. target_name .. ': \n' .. v, vim.log.levels.INFO)
end

local execCommand = function(v)
  local cmdstr = [[let @+ = ']] .. v .. [[']]
  vim.print(cmdstr)
  vim.cmd(cmdstr)
end

local function execClipCopy(v, target_name)
  execCommand(v)
  execNotify(v, target_name)
end

local M = {}

local function clipFileName()
  execClipCopy(fsutil.fileName(), "file name")
end

local function clipFileNameWithoutExt()
  execClipCopy(fsutil.fileNameWithoutExt(), "file name without ext")
end

local function clipFilePath()
  execClipCopy(fsutil.filePath(), "file path")
end

local function clipFileExt()
  execClipCopy(fsutil.fileExt(), "file extension")
end

local function clipDirPath()
  execClipCopy(fsutil.dirPath(), "dir path")
end


local function clipRelDirPath()
  local v = fsutil.dirPath()
  local e = fsutil.fileExt()
  local root_markers = rmark:generate_root_markers_by_ext(e)
  local pj_root = rmark:get_project_root_or_default(root_markers)

  local s = string.gsub(v, pj_root, "")

  vim.print("===== preferences.command.yank.clipRelDirPath() ===== ")
  vim.print('root_markers: ' .. vim.inspect(root_markers))
  vim.print('     pj_root: ' .. pj_root)
  vim.print('           v: ' .. v)
  vim.print('           s: ' .. s)
  execClipCopy(s, "relative dir path")
end

local function clipRelFilePath()
  local v = fsutil.dirPath()
  local e = fsutil.fileExt()
  local root_markers = rmark:generate_root_markers_by_ext(e)
  local pj_root = rmark:get_project_root_or_default(root_markers)

  local s = string.gsub(v, pj_root, "")
  vim.print("===== preferences.command.yank.clipRelFilePath() ===== ")
  vim.print('root_markers: ' .. vim.inspect(root_markers))
  vim.print('     pj_root: ' .. pj_root)
  vim.print('           v: ' .. v)
  vim.print('           s: ' .. s)
  execClipCopy(s, "relative file path")
end


M.setup = function()
  local opts_clip_file_name = {
    desc = "copy to OS clipboard: current buffer file name",
  }
  local opts_clip_file_name_without_ext = {
    desc = "copy to OS clipboard: current buffer file name without ext",
  }
  local opts_clip_file_path = {
    desc = "copy to OS clipboard: current buffer file path",
  }
  local opts_clip_dir_path  = {
    desc = "copy to OS clipboard: current buffer dir path",
  }
  local opts_clip_rel_dir_path  = {
    desc = "copy to OS clipboard: current buffer dir path of relative to project root",
  }
  local opts_clip_rel_file_path  = {
    desc = "copy to OS clipboard: current buffer file path of relative to project root",
  }

  vim.api.nvim_create_user_command("ClipFileName", clipFileName, opts_clip_file_name)
  vim.api.nvim_create_user_command("ClipFileNameWithoutExt", clipFileNameWithoutExt, opts_clip_file_name_without_ext)
  vim.api.nvim_create_user_command("ClipFilePath", clipFilePath, opts_clip_file_path)
  vim.api.nvim_create_user_command("ClipDirPath",  clipDirPath,  opts_clip_dir_path)

  vim.api.nvim_create_user_command("ClipRelFilePath", clipRelFilePath,  opts_clip_rel_file_path)
  vim.api.nvim_create_user_command("ClipRelDirPath",  clipRelDirPath,   opts_clip_rel_dir_path)

  vim.api.nvim_create_user_command("YankFileName", clipFileName, opts_clip_file_name)
  vim.api.nvim_create_user_command("YankFileExt", clipFileExt, opts_clip_file_name)
  vim.api.nvim_create_user_command("YankFileNameWithoutExt", clipFileNameWithoutExt, opts_clip_file_name_without_ext)
  vim.api.nvim_create_user_command("YankFilePath", clipFilePath, opts_clip_file_path)
  vim.api.nvim_create_user_command("YankDirPath",  clipDirPath,  opts_clip_dir_path)
  vim.api.nvim_create_user_command("YankFn", clipFileName, opts_clip_file_name)
  vim.api.nvim_create_user_command("YankFnwe", clipFileNameWithoutExt, opts_clip_file_name_without_ext)
  vim.api.nvim_create_user_command("YankFp", clipFilePath, opts_clip_file_path)
  vim.api.nvim_create_user_command("YankDp",  clipDirPath,  opts_clip_dir_path)

  vim.api.nvim_create_user_command("YankRelFilePath", clipRelFilePath,  opts_clip_rel_file_path)
  vim.api.nvim_create_user_command("YankRelDirPath",  clipRelDirPath,   opts_clip_rel_dir_path)
end

return M
