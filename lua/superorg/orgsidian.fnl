(fn title-or-current-datetime [maybe-title]
  (or maybe-title
      (os.date "%Y-%m-%d-%H-%M-%S")))


(lambda opts->orgsidian-opts [opts org-opts]
  (let [defaults {:obsidian {:legacy_commands false
                             :note_id_func title-or-current-datetime}     
                  :formatter {:format_on_save true}
                  :vault {:workspaces 
                            ; TODO: Allow path to be a table of extra options instead of just a string
                            (collect [name path (pairs opts.workspaces)]
                              (values path {: name}))}
                  ; TODO: Actually pass the correct thing once this is figured out elsewhere
                  ; TODO: Do we need this if we are calling orgmode setup ourselves? 
                  ; My guess is probably yes.
                  :orgmode org-opts}]
     (_G.vim.tbl_extend :force defaults (or opts.orgsidian_extra_opts {}))))

{: opts->orgsidian-opts}
