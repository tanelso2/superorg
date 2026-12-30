-- [nfnl] lua/superorg/keybindings.fnl
local function prompt_or_abort(opts, action)
  if (nil == action) then
    _G.error("Missing argument action on lua/superorg/keybindings.fnl:1", 2)
  else
  end
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/keybindings.fnl:1", 2)
  else
  end
  local function _3_(value)
    if __fnl_global__nil_3f(value) then
      return vim.notify("Prompt returned nil, aborting", vim.log.levels.INFO)
    else
      return action(value)
    end
  end
  return vim.ui.input(opts, _3_)
end
local function org_prop_paste_prompt()
  local function _5_(key)
    local paste_contents = vim.fn.getreg("+")
    local _let_6_ = require("superorg.org_extensions.property")
    local org_set_property = _let_6_.org_set_property
    return org_set_property(key, paste_contents)
  end
  return prompt_or_abort({prompt = "Property to paste: ", scope = "cursor"}, _5_)
end
local function get_closest_headline()
  local _let_7_ = require("orgmode.api")
  local closest_headline = _let_7_.closest_headline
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
    _G.error("Missing argument opts on lua/superorg/keybindings.fnl:33", 2)
  else
  end
  local _let_11_ = require("superorg.helpers.wk")
  local org_group = _let_11_["org-group"]
  local org_key = _let_11_["org-key"]
  local _let_12_ = require("superorg.org_extensions.property")
  local org_set_property_prompt = _let_12_.org_set_property_prompt
  local function _13_()
    return org_sort_children("title")
  end
  local function _14_()
    return org_sort_children("priority")
  end
  local function _15_()
    return org_sort_children("todo")
  end
  local function _16_()
    return org_sort_children("date")
  end
  local function _17_()
    return org_sort_siblings("title")
  end
  local function _18_()
    return org_sort_siblings("priority")
  end
  local function _19_()
    return org_sort_siblings("todo")
  end
  local function _20_()
    return org_sort_siblings("date")
  end
  return {org_group("p", "org-properties", __fnl_global__nf_2dicon(__fnl_global___f3_b0_90_95, "yellow")), org_key("pi", "org-prop-set", org_set_property_prompt, __fnl_global__nf_2dicon(__fnl_global___f3_b0_90_95, "azure")), org_key("pp", "org-prop-paste", org_prop_paste_prompt, __fnl_global__nf_2dicon(__fnl_global___ef_90_a9, "yellow")), org_group("m", "org-roam", __fnl_global__nf_2dicon(__fnl_global___ef_94_83, "green")), org_group("s", "org-sort", __fnl_global__nf_2dicon(__fnl_global___f3_b0_92_ba, "grey")), org_group("sc", "org-sort-children", __fnl_global__nf_2dicon(__fnl_global___f3_b1_8e_8c, "green")), org_group("ss", "org-sort-siblings", __fnl_global__nf_2dicon(__fnl_global___f3_b0_a9_9e, "yellow")), org_key("sct", "sort-by-title", _13_, __fnl_global__nf_2dicon(__fnl_global___f3_b0_97_b4, "azure")), org_key("scp", "sort-by-priority", _14_, __fnl_global__nf_2dicon(__fnl_global___f3_b0_98_83, "red")), org_key("sck", "sort-by-todo-keyword", _15_, __fnl_global__nf_2dicon(__fnl_global___ee_9a_9c, "green")), org_key("scd", "sort-by-date", _16_, __fnl_global__nf_2dicon(__fnl_global___ee_aa_b0, "blue")), org_key("sst", "sort-by-title", _17_, __fnl_global__nf_2dicon(__fnl_global___f3_b0_97_b4, "azure")), org_key("ssp", "sort-by-priority", _18_, __fnl_global__nf_2dicon(__fnl_global___f3_b0_98_83, "red")), org_key("ssk", "sort-by-todo-keyword", _19_, __fnl_global__nf_2dicon(__fnl_global___ee_9a_9c, "green")), org_key("ssd", "sort-by-date", _20_, __fnl_global__nf_2dicon(__fnl_global___ee_aa_b0, "blue"))}
end
local function setup_keybindings(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/keybindings.fnl:54", 2)
  else
  end
  local function _22_(args)
    local wk = require("which-key")
    local _let_23_ = require("superorg.helpers.which-key")
    local to_buffer_bindings = _let_23_.to_buffer_bindings
    local keys = get_keys()
    local buffered_keys = to_buffer_bindings(keys, args.buf)
    return wk.add(buffered_keys)
  end
  return create_org_autocmd(_22_)
end
return setup_keybindings
