
(local {: vim} _G)

(local example-options
  {:todo_states {:todo []
                 :done []}
   :color_scheme :light-rainbow
   :workspaces {:Notes "~/code/dotfiles/notes"}})

(fn setup [opts]
  (let [orgmode (require :orgmode)
        ;org-modern (require :org-modern)
        org-roam (require :org-roam)
        org-super-agenda (require :org-super-agenda)
        orgsidian (require :orgsidian)
        {: setup_colors} (require :superorg.colors)
        {: opts->orgsidian-opts} (require :superorg.orgsidian)
        {: opts->org-roam-opts} (require :superorg.org-roam)
        {: opts->org-super-agenda-opts} (require :superorg.superagenda)
        {: set_prefix} (require :superorg.config)
        {: setup-keybindings} (require :superorg.keybindings)
        {: orgmode-plugin-opts} (require :superorg.orgmode)
        org-opts (orgmode-plugin-opts opts)]
    ; TODO:
    ;; We don't need to explicitly call setup here, we don't disable the config for this plugin
    (set_prefix (or opts.org_prefix "<leader>o"))
    ;(org-modern.setup {})
    (orgmode.setup org-opts)
    (vim.lsp.enable "org")
    (setup_colors opts.color_scheme)
    (require :superorg.org_extensions)
    (setup-keybindings opts)
    (org-roam.setup (opts->org-roam-opts opts))
    (org-super-agenda.setup (opts->org-super-agenda-opts opts))
    (orgsidian.setup (opts->orgsidian-opts opts org-opts))))

{: setup}
