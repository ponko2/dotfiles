local M = {}

local thresholds = { 7, 12, 17, 21, 24, 26, 28, 30 }
local state = { count = 0, last = 0, dir = nil }

---@param key 'j'|'k'|'gj'|'gk'
---@return string
function M.motion(key)
  if vim.v.count > 0 then
    state.count = 0
    return key
  end
  local now = vim.uv.hrtime() / 1e6 -- hrtime is in ns; convert to ms
  if state.dir ~= key or now - state.last > 150 then
    state.count = 0
  end
  state.dir = key
  state.last = now
  local step = #thresholds
  for i, threshold in ipairs(thresholds) do
    if state.count < threshold then
      step = i
      break
    end
  end
  state.count = math.min(state.count + 1, thresholds[#thresholds])
  return step .. key
end

return M
