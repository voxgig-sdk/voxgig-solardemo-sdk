-- VoxgigSolardemo SDK error

local json = require("dkjson")

---@class VoxgigSolardemoError
local VoxgigSolardemoError = {}
VoxgigSolardemoError.__index = VoxgigSolardemoError

-- Reachable for a debugger, absent from the table itself: the context holds
-- the live spec and options, and an error is what gets dumped or encoded.
local CONTEXT = setmetatable({}, { __mode = "k" })

-- What a failure was caused by, kept for a debugger and out of every dump:
-- a platform message can hold a path.
local CAUSE = setmetatable({}, { __mode = "k" })


function VoxgigSolardemoError.new(code, msg, ctx)
  local self = setmetatable({}, VoxgigSolardemoError)
  self.is_sdk_error = true
  self.sdk = "VoxgigSolardemo"
  self.code = code or ""
  self.msg = msg or ""
  self.result = nil
  self.spec = nil
  self.status = -1
  CONTEXT[self] = ctx
  return self
end


function VoxgigSolardemoError:context()
  return CONTEXT[self]
end


function VoxgigSolardemoError:cause(...)
  if select("#", ...) > 0 then
    CAUSE[self] = ...
  end
  return CAUSE[self]
end


function VoxgigSolardemoError:error()
  return self.msg
end


function VoxgigSolardemoError:not_found()
  return 404 == self.status
end


-- What make_error attached is already cleaned; the context is not part of
-- the record.
function VoxgigSolardemoError:to_table()
  return {
    sdk = self.sdk,
    code = self.code,
    msg = self.msg,
    status = self.status,
    result = self.result,
    spec = self.spec,
  }
end


function VoxgigSolardemoError:to_json()
  return json.encode(self:to_table())
end


function VoxgigSolardemoError:__tostring()
  return self.msg
end


function VoxgigSolardemoError.__tojson(self)
  return self:to_json()
end


return VoxgigSolardemoError
