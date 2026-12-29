
(fn states->superagenda-states [todo-states custom-fields]
  (let [default-fields [:filename :todo :headline :priority :date :tags]
        fields (or custom-fields default-fields)
        {: concat} (require :nfnl.core)]
    (concat
      (icollect [_ v (ipairs todo-states.todo)]
        {:name v.name
         :keymap (.. :o v.shortcut)
         :color v.color
         ; False for all todos
         :strike_through false
         : fields})
      (icollect [_ v (ipairs todo-states.complete)]
        {:name v.name
         :keymap (.. :o v.shortcut)
         :color v.color
         ; True for all completes
         :strike_through true
         : fields}))))

(lambda opts->org-super-agenda-opts [opts]
  (let [todo_states (states->superagenda-states opts.todo_states 
                                                ;; TODO: Is this lookup safe?
                                                (?. opts :superagenda :fields))
        {: vim} _G]
    (vim.tbl_extend :force (or opts.superagenda {})
      ;; Only need to convert the todo_states, everything else can just passed as-is
      {: todo_states})))
  

{: opts->org-super-agenda-opts}
