---@class OrgApi
local OrgApi = require("orgmode.api")
function OrgApi:closest_headline()
	local f = self:current()
	return f:get_closest_headline()
end
function OrgApi:hl()
	return self:closest_headline()
end

require("superorg.org_extensions.api_file")
require("superorg.org_extensions.api_headline")

-- TODO: Can any of this be upstreamed?
