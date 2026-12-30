(lambda all-directories [workspaces]
  (icollect [_ path (pairs workspaces)]
    path))

(lambda opts->org-roam-opts [opts]
  (let [roam-opts (or opts.roam {})

        prefix (or roam-opts.prefix (.. "<Leader>om"))
        templates (or roam-opts.templates [])
        use_vim_ui (or opts.use_vim_ui true)
        workspaces (or opts.workspaces (_G.vim.notify "superorg has no workspaces defined!"))
        {: primary-dir} (require :superorg.workspaces)
        directory (primary-dir opts)]
    {:bindings {: prefix}
     : directory
     :org_files (all-directories workspaces)
     : templates
     :ui {:input {: use_vim_ui}}}))

{: opts->org-roam-opts}
