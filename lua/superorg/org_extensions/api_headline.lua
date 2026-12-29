---@class OrgApiHeadline
local OrgApiHeadline = require("orgmode.api.headline")
function OrgApiHeadline:has_tag(tag)
	if vim.list_contains(self.tags, tag) then
		return true, "self"
	elseif vim.list_contains(self.all_tags, tag) then
		return true, "parent"
	else
		return false, nil
	end
end

function OrgApiHeadline:toggle_tag(tag)
	local org = require("orgmode")
	return self:_do_action(function()
		local headline = org.files:get_closest_headline()
		headline:toggle_tag(tag)
	end)
end

---comment
---@param siblings OrgHeadline[]
---@param key_fn fun(hl: OrgHeadline): string
---@return string[]|nil new_content
---@return number|nil start_line
---@return number|nil end_line
---@return OrgHeadline[]|nil sorted_headlines
local function sort_siblings(siblings, key_fn)
	if #siblings < 2 then
		return nil
	end

	local positions = {}
	for i, headline in ipairs(siblings) do
		table.insert(positions, {
			headline = headline,
			content = headline:get_lines(),
			range = headline:get_range(),
			key = key_fn(headline),
			index = i,
		})
	end

	local start_line = math.huge
	local end_line = 0
	for _, pos in ipairs(positions) do
		start_line = math.min(start_line, pos.range.start_line)
		end_line = math.max(end_line, pos.range.end_line)
	end

	table.sort(positions, function(a, b)
		if a.key == b.key then
			-- Compare titles
			return a.headline:get_title():lower() < b.headline:get_title():lower()
		else
			return a.key < b.key
		end
	end)

	local new_content = {}
	local sorted_headlines = {}
	for _, pos in ipairs(positions) do
		vim.list_extend(new_content, pos.content)
		table.insert(sorted_headlines, pos.headline)
	end

	return new_content, start_line, end_line, sorted_headlines
end

---comment
---@param key string
---@return fun(hl: OrgHeadline): string|number
local function get_key_fn(key)
	if key == "title" then
		return function(hl)
			return hl:get_title():lower()
		end
	elseif key == "date" then
		return function(hl)
			local scheduled = hl:get_scheduled_date()
			local deadline = hl:get_deadline_date()
			-- use math.huge to send items without a timestamp to the end of the list
			local sched_ts = (scheduled and scheduled.timestamp) or math.huge
			local deadline_ts = (deadline and deadline.timestamp) or math.huge
			return math.min(sched_ts, deadline_ts)
		end
	elseif key == "priority" then
		return function(hl)
			return hl:get_priority()
		end
	elseif key == "todo" then
		return function(hl)
			local _, _, _, idx = hl:get_todo()
			-- Send ones without TODO keywords to the top
			return idx or 0
		end
	else
		error("Unknown key: " .. key)
	end
end

function OrgApiHeadline:sort_siblings(key)
	key = key or "title"
	local org = require("orgmode")
	return org.files:update_file(self.file.filename, function(file)
		local item = file:get_closest_headline({ self.position.start_line, 0 })
		local parent = item:get_parent_headline()
		local siblings
		if parent == nil or parent.headline == nil then
			-- This parent is the document root
			siblings = file:get_top_level_headlines()
		else
			siblings = parent:get_child_headlines()
		end
		local key_fn = get_key_fn(key)
		local new_content, start_line, end_line, sorted = sort_siblings(siblings, key_fn)
		if new_content == nil then
			vim.notify("org-sort-siblings - Found nothing to sort", vim.log.levels.INFO)
			return
		end

		local bufnr = file:bufnr()
		if bufnr == -1 then
			vim.notify("Failed to load buffer", vim.log.levels.ERROR)
			return
		end

		vim.api.nvim_buf_set_lines(bufnr, start_line - 1, end_line, false, new_content)
		-- TODO: Find where the current headline goes after sorting and move the cursor to it
		-- vim.fn.cursor({ new_cursor_line, 1 })
	end)
end

function OrgApiHeadline:sort_children(key)
	if #self.headlines == 0 then
		vim.notify("org-sort-children: no children to sort", vim.log.levels.ERROR)
	end
	local first_child = self.headlines[1]
	return first_child:sort_siblings(key)
end

local COST_KEY = "COST"
local TOTAL_COST_KEY = "TOTAL_COST"
local CART_COST_KEY = "CART_COST"

---comment
---@param hl OrgHeadline
---@param key string
---@param default ?number
local function get_property_as_number(hl, key, default)
	default = default or 0
	local v = hl:get_property(key, false)
	if v ~= nil then
		return tonumber(v)
	else
		return default
	end
end

---comment
---@param hl OrgHeadline
---@return number total_cost
---@return number cart_cost
local function sum_costs_for_hl(hl)
	local title = hl:get_title()
	-- vim.notify("Processing headline with title '" .. title .. "'")
	local self_cost = get_property_as_number(hl, COST_KEY)
	local total_cost = self_cost
	local cart_cost = 0
	for i = 1, #hl:get_child_headlines() do
		local child = hl:get_child_headlines()[i]
		local child_total, child_cart = sum_costs_for_hl(child)
		total_cost = total_cost + child_total
		cart_cost = cart_cost + child_cart
	end
	if hl:has_tag("cart") then
		cart_cost = total_cost
	end
	return total_cost, cart_cost
end

function OrgApiHeadline:sum_costs()
	local org = require("orgmode")
	return org.files:update_file(self.file.filename, function(file)
		local hl = file:get_closest_headline({ self.position.start_line, 0 })
		local total_cost, cart_cost = sum_costs_for_hl(hl)
		if cart_cost == 0 and total_cost == 0 then
			vim.notify("org-sum-costs: will not write properties, child costs summed to zero", vim.log.levels.ERROR)
			return
		end
		if cart_cost > 0 then
			hl:set_property(CART_COST_KEY, tostring(cart_cost))
		end
		if total_cost > 0 then
			hl:set_property(TOTAL_COST_KEY, tostring(total_cost))
		end
	end)
	--
	-- local self_cost = tonumber(self:get_property(COST_KEY)) or 0
	-- local total_cost = self_cost
	-- local cart_cost = 0
	-- for _, child in ipairs(self.headlines) do
	--   vim.notify("Headline with title '" .. child.title .. "' is being processed.", vim.log.levels.DEBUG)
	--   child:sum_costs()
	--   self:reload()
	--   child:reload()
	--   local child_cost = tonumber(child:get_property(COST_KEY)) or 0
	--   local child_total = tonumber(child:get_property(TOTAL_COST_KEY)) or 0
	--   local child_cart = tonumber(child:get_property(CART_COST_KEY)) or 0
	--   vim.notify(
	--     "child_total = " .. child_total .. "\nchild_cart = " .. child_cart .. "\nchild_cost = " .. child_cost,
	--     vim.log.levels.DEBUG
	--   )
	--   total_cost = total_cost + child_total
	--   cart_cost = cart_cost + child_cart
	-- end
	-- vim.notify("Setting " .. TOTAL_COST_KEY .. " to " .. total_cost, vim.log.levels.DEBUG)
	-- self:set_property(TOTAL_COST_KEY, tostring(total_cost))
	-- -- If this item is included in the cart, everything in the total goes into the cart cost
	-- if self:has_tag("cart") then
	--   cart_cost = total_cost
	-- end
	-- vim.notify("Setting " .. CART_COST_KEY .. " to " .. cart_cost, vim.log.levels.DEBUG)
	-- self:set_property(CART_COST_KEY, tostring(cart_cost))
end
