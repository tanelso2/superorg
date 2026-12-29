---@class OrgApiFile
local OrgApiFile = require("orgmode.api.file")
function OrgApiFile:tag_counts()
	local ret = {}
	for _, hl in ipairs(self.headlines) do
		for _, tag in ipairs(hl.tags) do
			local curr = (ret[tag] or 0)
			ret[tag] = curr + 1
		end
	end
	return ret
end

function OrgApiFile:all_tags()
	local tags = vim.tbl_keys(self:tag_counts())
	table.sort(tags)
	return tags
end

function OrgApiFile:top_tags(k)
	local counts = self:tag_counts()
	local ps = vim.iter(pairs(counts)):totable()
	table.sort(ps, function(a, b)
		local n_diff = b[2] - a[2]
		if n_diff == 0 then
			return a[1] < b[1]
		else
			return n_diff < 0
		end
	end)
	local top_k = vim.list_slice(ps, 1, k)
	local ret = vim.iter(top_k)
		:map(function(p)
			return p[1]
		end)
		:totable()
	return ret
end
