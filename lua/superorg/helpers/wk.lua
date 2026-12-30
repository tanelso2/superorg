-- [nfnl] lua/superorg/helpers/wk.fnl
local function wk_key(keys, desc, action, icon)
  if (nil == icon) then
    _G.error("Missing argument icon on lua/superorg/helpers/wk.fnl:1", 2)
  else
  end
  if (nil == action) then
    _G.error("Missing argument action on lua/superorg/helpers/wk.fnl:1", 2)
  else
  end
  if (nil == desc) then
    _G.error("Missing argument desc on lua/superorg/helpers/wk.fnl:1", 2)
  else
  end
  if (nil == keys) then
    _G.error("Missing argument keys on lua/superorg/helpers/wk.fnl:1", 2)
  else
  end
  return {action, [0] = keys, desc = desc, icon = icon}
end
local function wk_group(keys, name, icon, _3fopts)
  if (nil == icon) then
    _G.error("Missing argument icon on lua/superorg/helpers/wk.fnl:7", 2)
  else
  end
  if (nil == name) then
    _G.error("Missing argument name on lua/superorg/helpers/wk.fnl:7", 2)
  else
  end
  if (nil == keys) then
    _G.error("Missing argument keys on lua/superorg/helpers/wk.fnl:7", 2)
  else
  end
  return vim.tbl_extend("force", {[0] = keys, group = name, icon = icon}, (_3fopts or {}))
end
local function wk_icon(icon_str, color)
  if (nil == color) then
    _G.error("Missing argument color on lua/superorg/helpers/wk.fnl:10", 2)
  else
  end
  if (nil == icon_str) then
    _G.error("Missing argument icon-str on lua/superorg/helpers/wk.fnl:10", 2)
  else
  end
  return {icon = icon_str, color = color}
end
local function hydra_mode(prefix)
  if (nil == prefix) then
    _G.error("Missing argument prefix on lua/superorg/helpers/wk.fnl:14", 2)
  else
  end
  local _let_11_ = require("which-key")
  local show = _let_11_.show
  return show({keys = prefix, loop = true})
end
local function org_key(keys, desc, action, icon)
  if (nil == icon) then
    _G.error("Missing argument icon on lua/superorg/helpers/wk.fnl:18", 2)
  else
  end
  if (nil == action) then
    _G.error("Missing argument action on lua/superorg/helpers/wk.fnl:18", 2)
  else
  end
  if (nil == desc) then
    _G.error("Missing argument desc on lua/superorg/helpers/wk.fnl:18", 2)
  else
  end
  if (nil == keys) then
    _G.error("Missing argument keys on lua/superorg/helpers/wk.fnl:18", 2)
  else
  end
  local _let_16_ = require("superorg.config")
  local get_prefix = _let_16_.get_prefix
  local prefix = get_prefix()
  local k = (prefix .. keys)
  return wk_key(k, desc, action, icon)
end
local function org_group(keys, name, icon, _3fopts)
  if (nil == icon) then
    _G.error("Missing argument icon on lua/superorg/helpers/wk.fnl:24", 2)
  else
  end
  if (nil == name) then
    _G.error("Missing argument name on lua/superorg/helpers/wk.fnl:24", 2)
  else
  end
  if (nil == keys) then
    _G.error("Missing argument keys on lua/superorg/helpers/wk.fnl:24", 2)
  else
  end
  local _let_20_ = require("superorg.config")
  local get_prefix = _let_20_.get_prefix
  local prefix = get_prefix()
  local k = (prefix .. keys)
  return wk_group(k, name, icon, _3fopts)
end
local function to_buffer_bindings(bindings, buf)
  if (nil == buf) then
    _G.error("Missing argument buf on lua/superorg/helpers/wk.fnl:30", 2)
  else
  end
  if (nil == bindings) then
    _G.error("Missing argument bindings on lua/superorg/helpers/wk.fnl:30", 2)
  else
  end
  local ret
  
      vim.iter(bindings)
      :map(function(k)
        return vim.tbl_extend("force", k, { buffer = buf })
      end)
      :totable()
  ret = nil
  return ret
end
local wk_key0 = wk_key
local wk_group0 = wk_group
local hydra_mode0 = hydra_mode
local org_key0 = org_key
local org_group0 = org_group
local wk_icon0 = wk_icon
local to_buffer_bindings0 = to_buffer_bindings
return {wk_key = wk_key0, ["wk-key"] = wk_key, wk_group = wk_group0, ["wk-group"] = wk_group, ["wk-icon"] = wk_icon, wk_icon = wk_icon0, hydra_mode = hydra_mode0, ["hydra-mode"] = hydra_mode, ["to-buffer-bindings"] = to_buffer_bindings, to_buffer_bindings = to_buffer_bindings0, org_key = org_key0, ["org-key"] = org_key, org_group = org_group0, ["org-group"] = org_group}
