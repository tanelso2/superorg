-- [nfnl] lua/superorg/workspaces.fnl
local function primary_dir(opts)
  if (nil == opts) then
    _G.error("Missing argument opts on lua/superorg/workspaces.fnl:1", 2)
  else
  end
  return opts.workspaces[(opts.primary_workspace or "Notes")]
end
local function all_directories(workspaces)
  if (nil == workspaces) then
    _G.error("Missing argument workspaces on lua/superorg/workspaces.fnl:5", 2)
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
return {["primary-dir"] = primary_dir, ["all-directories"] = all_directories}
