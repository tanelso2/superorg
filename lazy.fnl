(import-macros {: mixed-table} 
               :macros)

(local plugins
  {:nfnl "Olical/nfnl"
   :orgmode "nvim-orgmode/orgmode"
   :org-roam "chipsenkbeil/org-roam.nvim"
   :org-super-agenda "hamidi-dev/org-super-agenda.nvim"
   :org-modern "danilshvalov/org-modern.nvim"
   :obsidian "obsidian-nvim/obsidian.nvim"
   :orgsidian "max-wolf-cpp/orgsidian"
   :superorg "tanelso2/superorg"})

(mixed-table [plugins.superorg]
  {:dependencies [plugins.nfnl ; Just needed for some helper fennel functions
                  (mixed-table [plugins.orgmode]
                    {:event :VeryLazy
                     :ft [:org]
                     :dependencies [plugins.org-modern
                                    plugins.org-roam]
                     :config false})
                  (mixed-table [plugins.org-super-agenda]
                    {:config false
                     :dependencies [plugins.orgmode]})
                  (mixed-table [plugins.org-roam]
                    {:config false
                     ;; TODO: Recursive dependencies???
                     :dependencies [plugins.orgmode]})
                  (mixed-table [plugins.orgsidian]
                    {:config false
                     :dependencies [plugins.orgmode plugins.obsidian]})]})
