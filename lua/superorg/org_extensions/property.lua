local _M = {}

local function org_set_property(key, value)
	local org = require("orgmode.api")
	local headline = org:closest_headline()
	if headline == nil then
		vim.notify("Cannot set property, could not find headline", vim.log.levels.ERROR)
		return
	else
		if value == "" then
			-- Remove property
			headline:set_property(key, nil)
		else
			headline:set_property(key, value)
		end
	end
end

local function org_set_property_prompt()
	vim.ui.input({ prompt = "Property Name: ", scope = "cursor" }, function(key)
		if key == nil then
			-- input prompt was cancelled, abort
			return
		end
		vim.ui.input({ prompt = "Property Value for " .. key .. ": ", scope = "cursor" }, function(value)
			if value == nil then
				-- input prompt was cancelled, abort
				return
			end
			org_set_property(key, value)
		end)
	end)
end

local OrgProperty = {}

function OrgProperty:new(key, opts)
	local data = {}
	opts = opts or {}
	data.key = key
	data.open_prefix = opts.open_prefix
	setmetatable(data, self)
	self.__index = self
	return data
end

function OrgProperty:get()
	local org = require("orgmode.api")
	local headline = org:closest_headline()
	if headline == nil then
		return nil
	end
	local curr = headline:get_property(self.key)
	return curr
end

function OrgProperty:set(value)
	org_set_property(self.key, value)
end

function OrgProperty:prompt()
	local curr = self:get()
	vim.ui.input({ prompt = self.key .. ": ", scope = "cursor", default = curr }, function(val)
		if val == nil then
			-- input prompt was cancelled, do nothing
			return
		end
		self:set(val)
	end)
end

function OrgProperty:open()
	local link = self:get()
	if link == nil then
		vim.notify(
			"Cannot open property for current headline. " .. self.key .. " property is nil",
			vim.log.levels.ERROR
		)
		return
	end
	if self.open_prefix ~= nil then
		link = self.open_prefix .. link
	end
	vim.ui.open(link)
end

_M.OrgProperty = OrgProperty
_M.org_set_property = org_set_property
_M.org_set_property_prompt = org_set_property_prompt

return _M
