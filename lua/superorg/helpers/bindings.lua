local _M = {}

function _M.to_buffer_bindings(bindings, buf)
	return vim.iter(bindings)
		:map(function(k)
			return vim.tbl_extend("force", k, { buffer = buf })
		end)
		:totable()
end

return _M
