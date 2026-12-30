---@class OrgApi
local OrgApi = require("orgmode.api")
function OrgApi:closest_headline()
	local headline = self.current():get_closest_headline()
	if headline == nil then
		vim.notify("Could not find headline", vim.log.levels.ERROR)
		return nil
	else
		return headline
	end
end
function OrgApi:hl()
	return self:closest_headline()
end
