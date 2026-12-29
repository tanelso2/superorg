-- [nfnl] lua/superorg/orgsidian.fnl
local function title_or_current_datetime(maybe_title)
  return (maybe_title or os.date("%Y-%m-%d-%H-%M-%S"))
end
local function opts__3eorgsidian_opts(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/orgsidian.fnl:6", 2)
  else
  end
  local defaults
  local _2_
  do
    local tbl_21_ = {}
    for name, path in pairs(opts.workspaces) do
      local k_22_, v_23_ = path, {name = name}
      if ((k_22_ ~= nil) and (v_23_ ~= nil)) then
        tbl_21_[k_22_] = v_23_
      else
      end
    end
    _2_ = tbl_21_
  end
  defaults = {obsidian = {note_id_func = title_or_current_datetime, legacy_commands = false}, formatter = {format_on_save = true}, vault = {workspaces = _2_}, orgmode = {}}
  return _G.vim.tbl_extend("force", defaults, opts.orgsidian_maybe)
end
return {["opts->orgsidian-opts"] = opts__3eorgsidian_opts}
