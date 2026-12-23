-- ---------------------------------------------------------------------------
-- COMMAND: YANK FILESYSTEM INFO
-- ---------------------------------------------------------------------------

local fsutil = require("utils.fs")

local function _execNotify(v, target_name)
  vim.notify('Search ' .. target_name .. ': \n' .. v, vim.log.levels.INFO)
end

local M = {}

local function _exec(v, target_desc)
  vim.fn.setreg('/', v)
  _execNotify(v, target_desc)
end

local function _clipFileName()
  _exec(fsutil.fileName(), "file name")
end

local function _clipFileNameWithoutExt()
  _exec(fsutil.fileNameWithoutExt(), "file name without ext")
end


M.setup = function()
  local opts_search_file_name = {
    desc = "search: current buffer file name",
  }
  local opts_search_file_name_without_ext = {
    desc = "search: current buffer file name without ext",
  }

  vim.api.nvim_create_user_command("SearchFileName",            _clipFileName,            opts_search_file_name)
  vim.api.nvim_create_user_command("SearchFileNameWithoutExt",  _clipFileNameWithoutExt,  opts_search_file_name_without_ext)
end

return M
