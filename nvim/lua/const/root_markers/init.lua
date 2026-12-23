-- ---------------------------------------------------------------------------
-- ROOT MARKERS PREFERENCES
-- ---------------------------------------------------------------------------

local models    = require("const.root_markers.models")
local functions = require("const.root_markers.functions")

local M = {
  models = models,
  fn = functions,
}

--- @see plugins.rc.config.root_markers.functions.get_project_root_or_default
function M:get_project_root_or_default(rm_config)
  return functions.get_project_root_or_default(rm_config or models.flattened)
end

--- @see plugins.rc.config.root_markers.functions.generate_root_markers_by_ext
function M:generate_root_markers_by_ext(extstr)
  return functions.generate_root_markers_by_ext(extstr)
end

return M
