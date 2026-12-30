local _M = {}

---comment
---@return nil | string
function _M.get_prefix()
	return _M["org_prefix"]
end

function _M.set_prefix(value)
	_M["org_prefix"] = value
end

return _M
