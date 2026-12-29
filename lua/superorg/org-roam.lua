-- [nfnl] lua/superorg/org-roam.fnl
local function all_directories(workspaces)
  if (nil == workspaces) then
    _G.error("Missing argument workspaces on lua/superorg/org-roam.fnl:1", 2)
  else
  end
  local tbl_26_ = {}
  local i_27_ = 0
  for _, path in pairs(workspaces) do
    local val_28_ = path
    if (nil ~= val_28_) then
      i_27_ = (i_27_ + 1)
      tbl_26_[i_27_] = val_28_
    else
    end
  end
  return tbl_26_
end
local function opts__3eorg_roam_opts(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/org-roam.fnl:5", 2)
  else
  end
  local roam_opts = (opts.roam or {})
  local prefix = (roam_opts.prefix or "<Leader>om")
  local templates = (roam_opts.templates or {})
  local use_vim_ui = (opts.use_vim_ui or true)
  local workspaces = (opts.workspaces or _G.vim.notify("superorg has no workspaces defined!"))
  local _let_4_ = require("superorg.workspaces")
  local primary_dir = _let_4_["primary-dir"]
  local directory = primary_dir(opts)
  return {bindings = {prefix = prefix}, directory = directory, org_files = all_directories(workspaces), templates = templates, ui = {input = {use_vim_ui = use_vim_ui}}}
end
return {["opts->org-roam-opts"] = opts__3eorg_roam_opts}
