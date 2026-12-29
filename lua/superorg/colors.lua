local _M = {}

local colors = {
	zebra = {
		white = "#EEEEEE",
		light_gray = "#999999",
		dark_gray = "#BBBBBB",
		black = "#444444",
	},
	illini = {
		blue = "#13294B",
		orange = "#FF6600",
	},
}

local function bg(color)
	return { bg = color }
end

local function make_repeating_palette(...)
	local args = { ... }
	local n = #args
	local ret = {}
	for i = 1, 8 do
		local idx = (i % n) + 1
		local v = args[idx]
		table.insert(ret, v)
	end
	return ret
end

_M.palettes = {
	rainbow = {
		"#FF0000",
		"#FF7700",
		"#FFFF00",
		"#00FF00",
		"#00FFFF",
		"#0077FF",
		"#AA00FF",
	},
	light_rainbow = {
		"#FF7777",
		"#FFDD77",
		"#FFFF77",
		"#77FF77",
		"#77FFFF",
		"#777FFF",
		"#CC77FF",
		"#FF88FF",
	},
	illini = make_repeating_palette(colors.illini.orange, colors.illini.blue),
	zebra = make_repeating_palette(colors.zebra.white, colors.zebra.dark_gray),
	zebra_block = make_repeating_palette(
		{ bg = colors.zebra.white, fg = colors.zebra.black },
		{ bg = colors.zebra.dark_gray, fg = colors.zebra.white }
	),
	illini_block = make_repeating_palette(bg(colors.illini.orange), bg(colors.illini.blue)),
}

function _M.setup_colors(palette_name)
	local palette = _M.palettes[palette_name or "light_rainbow"]
	for i, color in ipairs(palette) do
		local style
		if type(color) == "string" then
			style = { fg = color }
		else
			style = color
		end
		vim.api.nvim_set_hl(0, "@org.headline.level" .. i, style)
	end
end

return _M
