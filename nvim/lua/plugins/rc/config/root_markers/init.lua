-- ---------------------------------------------------------------------------
-- ROOT MARKERS PREFERENCES
-- ---------------------------------------------------------------------------

local basepath = "plugins.rc.config.root_markers"

local models = require(basepath .. ".models")
local functions = require(basepath .. ".functions")

local M = {
  models = models,
  fn = functions,
}

--- @see plugins.rc.config.root_markers.functions.get_root_markers_or_default
function M:get_root_markers_or_default()
  return functions.get_root_markers_or_default(M.models.flattened)
end

return M
