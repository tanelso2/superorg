-- [nfnl] lua/superorg/superagenda.fnl
local function states__3esuperagenda_states(todo_states, custom_fields)
  local default_fields = {"filename", "todo", "headline", "priority", "date", "tags"}
  local fields = (custom_fields or default_fields)
  local _let_1_ = require("nfnl.core")
  local concat = _let_1_.concat
  local _2_
  do
    local tbl_26_ = {}
    local i_27_ = 0
    for _, v in ipairs(todo_states.todo) do
      local val_28_ = {name = v.name, keymap = ("o" .. v.shortcut), color = v.color, fields = fields, strike_through = false}
      if (nil ~= val_28_) then
        i_27_ = (i_27_ + 1)
        tbl_26_[i_27_] = val_28_
      else
      end
    end
    _2_ = tbl_26_
  end
  local function _4_()
    local tbl_26_ = {}
    local i_27_ = 0
    for _, v in ipairs(todo_states.complete) do
      local val_28_ = {name = v.name, keymap = ("o" .. v.shortcut), color = v.color, strike_through = true, fields = fields}
      if (nil ~= val_28_) then
        i_27_ = (i_27_ + 1)
        tbl_26_[i_27_] = val_28_
      else
      end
    end
    return tbl_26_
  end
  return concat(_2_, _4_())
end
local function opts__3eorg_super_agenda_opts(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/superagenda.fnl:22", 2)
  else
  end
  local todo_states
  local function _8_()
    local t_7_ = opts
    if (nil ~= t_7_) then
      t_7_ = t_7_.superagenda
    else
    end
    if (nil ~= t_7_) then
      t_7_ = t_7_.fields
    else
    end
    return t_7_
  end
  todo_states = states__3esuperagenda_states(opts.todo_states, _8_())
  local vim = _G.vim
  return vim.tbl_extend("force", (opts.superagenda or {}), {todo_states = todo_states})
end
return {["opts->org-super-agenda-opts"] = opts__3eorg_super_agenda_opts}
