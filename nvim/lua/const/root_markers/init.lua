-- ---------------------------------------------------------------------------
-- ROOT MARKERS PREFERENCES
-- ---------------------------------------------------------------------------

local basepath = "const.root_markers"

local models = require(basepath .. ".models")
local functions = require(basepath .. ".functions")

local M = {
  models = models,
  fn = functions,
}

--- @see plugins.rc.config.root_markers.functions.get_project_root_or_default
function M:get_project_root_or_default(rm_config)
  vim.print("===== const.root_markers.init.M:get_project_root_or_default() ===== ")
  vim.print("   rm_config: " .. vim.inspect(rm_config))
  return functions.get_project_root_or_default(rm_config or models.flattened)
end

--- @see plugins.rc.config.root_markers.functions.generate_root_markers_by_ext
function M:generate_root_markers_by_ext(extstr)
  vim.print("===== const.root_markers.init.M:generate_root_markers_by_ext() ===== ")
  vim.print("   extstr: " .. vim.inspect(extstr))
  return functions.generate_root_markers_by_ext(extstr)
end

return M
