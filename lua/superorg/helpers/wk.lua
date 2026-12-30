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
  return vim.tbl_extend("force", {[0] = keys, group = name, icon = icon}, (opts or {}))
end
local function hydra_mode(prefix)
  if (nil == prefix) then
    _G.error("Missing argument prefix on lua/superorg/helpers/wk.fnl:10", 2)
  else
  end
  local _let_9_ = require("which-key")
  local show = _let_9_.show
  return show({keys = prefix, loop = true})
end
local function org_key(keys, desc, action, icon)
  if (nil == icon) then
    _G.error("Missing argument icon on lua/superorg/helpers/wk.fnl:14", 2)
  else
  end
  if (nil == action) then
    _G.error("Missing argument action on lua/superorg/helpers/wk.fnl:14", 2)
  else
  end
  if (nil == desc) then
    _G.error("Missing argument desc on lua/superorg/helpers/wk.fnl:14", 2)
  else
  end
  if (nil == keys) then
    _G.error("Missing argument keys on lua/superorg/helpers/wk.fnl:14", 2)
  else
  end
  local _let_14_ = require("superorg.config")
  local get_prefix = _let_14_.get_prefix
  local prefix = get_prefix()
  local k = (prefix .. keys)
  return wk_key(k, desc, action, icon)
end
local function org_group(keys, name, icon, _3fopts)
  if (nil == icon) then
    _G.error("Missing argument icon on lua/superorg/helpers/wk.fnl:20", 2)
  else
  end
  if (nil == name) then
    _G.error("Missing argument name on lua/superorg/helpers/wk.fnl:20", 2)
  else
  end
  if (nil == keys) then
    _G.error("Missing argument keys on lua/superorg/helpers/wk.fnl:20", 2)
  else
  end
  local _let_18_ = require("superorg.config")
  local get_prefix = _let_18_.get_prefix
  local prefix = get_prefix()
  local k = (prefix .. keys)
  return wk_group(k, name, icon, opts)
end
local wk_key0 = wk_key
local wk_group0 = wk_group
local hydra_mode0 = hydra_mode
local org_key0 = org_key
local org_group0 = org_group
return {wk_key = wk_key0, ["wk-key"] = wk_key, wk_group = wk_group0, ["wk-group"] = wk_group, hydra_mode = hydra_mode0, ["hydra-mode"] = hydra_mode, org_key = org_key0, ["org-key"] = org_key, org_group = org_group0, ["org-group"] = org_group}
