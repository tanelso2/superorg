local _M = {}

_M.hydra_icon = { icon = "󱔎", color = "green" }

function _M.in_hydra_mode()
	local state = require("which-key.state")
	return state.state ~= nil and state.state.filter.loop == true
end

function _M.start_hydra(prefix)
	local wk = require("which-key")
	wk.show({
		keys = prefix,
		loop = true,
	})
end

function _M.hydra_key(prefix)
	return {
		"<space>",
		function()
			_M.start_hydra(prefix)
		end,
		icon = _M.hydra_icon,
		desc = "Hydra Mode",
	}
end

function _M.maybe_hydra_key(prefix)
	if _M.in_hydra_mode() then
		return nil
	else
		return _M.hydra_key(prefix)
	end
end

function _M.to_buffer_bindings(bindings, buf)
	return vim.iter(bindings)
		:map(function(k)
			return vim.tbl_extend("force", k, { buffer = buf })
		end)
		:totable()
end

return _M
