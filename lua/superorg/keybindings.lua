-- [nfnl] lua/superorg/keybindings.fnl
local vim = _G.vim
local function prompt_or_abort(opts, action)
  if (nil == action) then
    _G.error("Missing argument action on lua/superorg/keybindings.fnl:5", 2)
  else
  end
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/keybindings.fnl:5", 2)
  else
  end
  local _let_3_ = require("nfnl.core")
  local nil_3f = _let_3_["nil?"]
  local function _4_(value)
    if nil_3f(value) then
      return vim.notify("Prompt returned nil, aborting", vim.log.levels.INFO)
    else
      return action(value)
    end
  end
  return vim.ui.input(opts, _4_)
end
local function org_prop_paste_prompt()
  local function _6_(key)
    local paste_contents = vim.fn.getreg("+")
    local _let_7_ = require("superorg.org_extensions.property")
    local org_set_property = _let_7_.org_set_property
    return org_set_property(key, paste_contents)
  end
  return prompt_or_abort({prompt = "Property to paste: ", scope = "cursor"}, _6_)
end
local function get_closest_headline()
  local _let_8_ = require("orgmode.api")
  local closest_headline = _let_8_.closest_headline
  return closest_headline()
end
local function org_sort_siblings(key)
  local hl = get_closest_headline()
  if (hl == nil) then
    return nil
  else
    return hl:sort_siblings(key)
  end
end
local function org_sort_children(key)
  local hl = get_closest_headline()
  if (hl == nil) then
    return nil
  else
    return hl:sort_children(key)
  end
end
local function get_keys(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/keybindings.fnl:38", 2)
  else
  end
  local _let_12_ = require("superorg.helpers.wk")
  local org_group = _let_12_["org-group"]
  local org_key = _let_12_["org-key"]
  local wk_icon = _let_12_["wk-icon"]
  local _let_13_ = require("superorg.org_extensions.property")
  local org_set_property_prompt = _let_13_.org_set_property_prompt
  local function _14_()
    return org_sort_children("title")
  end
  local function _15_()
    return org_sort_children("priority")
  end
  local function _16_()
    return org_sort_children("todo")
  end
  local function _17_()
    return org_sort_children("date")
  end
  local function _18_()
    return org_sort_siblings("title")
  end
  local function _19_()
    return org_sort_siblings("priority")
  end
  local function _20_()
    return org_sort_siblings("todo")
  end
  local function _21_()
    return org_sort_siblings("date")
  end
  return {org_group("p", "org-properties", wk_icon("󰐕", "yellow")), org_key("pi", "org-prop-set", org_set_property_prompt, wk_icon("󰐕", "azure")), org_key("pp", "org-prop-paste", org_prop_paste_prompt, wk_icon("", "yellow")), org_group("m", "org-roam", wk_icon("", "green")), org_group("s", "org-sort", wk_icon("󰒺", "grey")), org_group("sc", "org-sort-children", wk_icon("󱎌", "green")), org_group("ss", "org-sort-siblings", wk_icon("󰩞", "yellow")), org_key("sct", "sort-by-title", _14_, wk_icon("󰗴", "azure")), org_key("scp", "sort-by-priority", _15_, wk_icon("󰘃", "red")), org_key("sck", "sort-by-todo-keyword", _16_, wk_icon("", "green")), org_key("scd", "sort-by-date", _17_, wk_icon("", "blue")), org_key("sst", "sort-by-title", _18_, wk_icon("󰗴", "azure")), org_key("ssp", "sort-by-priority", _19_, wk_icon("󰘃", "red")), org_key("ssk", "sort-by-todo-keyword", _20_, wk_icon("", "green")), org_key("ssd", "sort-by-date", _21_, wk_icon("", "blue"))}
end
local function setup_keybindings(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/keybindings.fnl:60", 2)
  else
  end
  local function _23_(args)
    local wk = require("which-key")
    local _let_24_ = require("superorg.helpers.wk")
    local to_buffer_bindings = _let_24_["to-buffer-bindings"]
    local keys = get_keys(opts)
    local notify = require("nfnl.notify")
    local buffered_keys = to_buffer_bindings(keys, args.buf)
    notify.info(buffered_keys)
    return wk.add(buffered_keys)
  end
  return vim.api.nvim_create_autocmd("FileType", {pattern = "org", callback = _23_})
end
return {["setup-keybindings"] = setup_keybindings}
