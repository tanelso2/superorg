-- [nfnl] lua/superorg/orgmode.fnl
local _local_1_ = require("nfnl.core")
local concat = _local_1_.concat
local function states__3eorg_todo_keywords(states)
  if (nil == states) then
    _G.error("Missing argument states on lua/superorg/orgmode.fnl:3", 2)
  else
  end
  local _3_
  do
    local tbl_26_ = {}
    local i_27_ = 0
    for _, v in ipairs(states.todo) do
      local val_28_ = (v.name .. "(" .. v.shortcut .. ")")
      if (nil ~= val_28_) then
        i_27_ = (i_27_ + 1)
        tbl_26_[i_27_] = val_28_
      else
      end
    end
    _3_ = tbl_26_
  end
  local function _5_()
    local tbl_26_ = {}
    local i_27_ = 0
    for _, v in ipairs(states.complete) do
      local val_28_ = (v.name .. "(" .. v.shortcut .. ")")
      if (nil ~= val_28_) then
        i_27_ = (i_27_ + 1)
        tbl_26_[i_27_] = val_28_
      else
      end
    end
    return tbl_26_
  end
  return concat(_3_, {"|"}, _5_())
end
local function states__3eorg_todo_keyword_faces(states)
  if (nil == states) then
    _G.error("Missing argument states on lua/superorg/orgmode.fnl:11", 2)
  else
  end
  local tbl_21_ = {}
  for _, v in ipairs(concat(states.todo, states.complete)) do
    local k_22_, v_23_
    do
      local key = v.name
      local face = (":foreground " .. v.color .. " :weight bold")
      k_22_, v_23_ = key, face
    end
    if ((k_22_ ~= nil) and (v_23_ ~= nil)) then
      tbl_21_[k_22_] = v_23_
    else
    end
  end
  return tbl_21_
end
local function orgmode_plugin_opts(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/orgmode.fnl:17", 2)
  else
  end
  local use_vim_ui = opts.use_vim_ui
  local todo_states = opts.todo_states
  local use_org_modern_menu = opts.use_org_modern_menu
  local org_extra_options = opts.org_extra_options
  local vim = _G.vim
  local _let_10_ = require("superorg.workspaces")
  local primary_dir = _let_10_["primary-dir"]
  local all_directories = _let_10_["all-directories"]
  local default_opts = {org_log_done = "time", org_log_repeat = "time", org_log_into_drawer = "LOGBOOK", org_ellipsis = "\226\128\166", org_startup_indented = true, org_use_tag_inheritance = true, org_tags_column = -80, win_split_mode = "auto", win_border = "none", org_id_method = "uuid", org_id_link_to_org_use_id = true, calendar_week_start_day = 0, org_use_property_inheritance = false}
  local managed_opts
  local _11_
  if use_org_modern_menu then
    local function _12_(data)
      local Menu = require("org-modern.menu")
      return Menu:new({}):open(data)
    end
    _11_ = {handler = _12_}
  else
    _11_ = {}
  end
  managed_opts = {org_todo_keywords = states__3eorg_todo_keywords(todo_states), org_todo_keyword_faces = states__3eorg_todo_keyword_faces(todo_states), org_capture_templates = opts.capture_templates, org_default_notes_file = vim.fs.joinpath(primary_dir(opts), "TODO.org"), org_agenda_files = all_directories(opts.workspaces), mappings = {org = {org_set_tags_command = "<Leader>oti"}}, hyperlinks = {sources = opts.custom_hyperlinks}, ui = {input = {use_vim_ui = use_vim_ui}, menu = _11_}}
  return vim.tbl_extend("force", default_opts, (org_extra_options or {}), managed_opts)
end
return {["orgmode-plugin-opts"] = orgmode_plugin_opts}
