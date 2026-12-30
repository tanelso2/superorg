-- [nfnl] lua/superorg/init.fnl
local vim = _G.vim
local example_options = {todo_states = {todo = {}, done = {}}, color_scheme = "light-rainbow", workspaces = {Notes = "~/code/dotfiles/notes"}}
local function setup(opts)
  local orgmode = require("orgmode")
  local org_modern = require("org-modern")
  local org_roam = require("org-roam")
  local org_super_agenda = require("org-super-agenda")
  local orgsidian = require("orgsidian")
  local _let_1_ = require("superorg.colors")
  local setup_colors = _let_1_.setup_colors
  local _let_2_ = require("superorg.orgsidian")
  local opts__3eorgsidian_opts = _let_2_["opts->orgsidian-opts"]
  local _let_3_ = require("superorg.org-roam")
  local opts__3eorg_roam_opts = _let_3_["opts->org-roam-opts"]
  local _let_4_ = require("superorg.superagenda")
  local opts__3eorg_super_agenda_opts = _let_4_["opts->org-super-agenda-opts"]
  local _let_5_ = require("superorg.config")
  local set_prefix = _let_5_.set_prefix
  local _let_6_ = require("superorg.keybindings")
  local setup_keybindings = _let_6_["setup-keybindings"]
  local _let_7_ = require("superorg.orgmode")
  local orgmode_plugin_opts = _let_7_["orgmode-plugin-opts"]
  local org_opts = orgmode_plugin_opts(opts)
  set_prefix((opts.org_prefix or "<leader>o"))
  org_modern.setup({})
  orgmode.setup(org_opts)
  vim.lsp.enable("org")
  setup_colors(opts.color_scheme)
  require("superorg.org_extensions")
  setup_keybindings()
  org_roam.setup(opts__3eorg_roam_opts(opts))
  org_super_agenda.setup(opts__3eorg_super_agenda_opts(opts))
  return orgsidian.setup(opts__3eorgsidian_opts(opts, org_opts))
end
return {setup = setup}
