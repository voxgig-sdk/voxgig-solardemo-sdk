-- VoxgigSolardemo SDK utility: make_context

local Context = require("core.context")

---@param ctxmap table
---@param basectx VoxgigSolardemoContext?
---@return VoxgigSolardemoContext
local function make_context_util(ctxmap, basectx)
  return Context.new(ctxmap, basectx)
end

return make_context_util
