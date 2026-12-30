(lambda prompt-or-abort [opts action]
  (vim.ui.input opts 
    (fn [value]
      (if (nil? value)
        (vim.notify "Prompt returned nil, aborting" vim.log.levels.INFO)
        (action value)))))

(fn org-prop-paste-prompt []
    "Gets a property name from prompt, then sets that property to the value in the system clipboard"
    (prompt-or-abort
      {:prompt "Property to paste: " :scope :cursor} 
      (fn [key]
        (let [paste-contents (vim.fn.getreg :+)
              {: org_set_property} (require :superorg.org_extensions.property)]
          (org_set_property key paste-contents)))))

(fn get-closest-headline []
  (let [{: closest_headline} (require :orgmode.api)]
    (closest_headline)))

(fn org-sort-siblings [key]
  (let [hl (get-closest-headline)]
    (if (= hl nil)
      nil
      (hl:sort_siblings key))))

(fn org-sort-children [key]
  (let [hl (get-closest-headline)]
    (if (= hl nil)
      nil
      (hl:sort_children key))))

(lambda get-keys [opts]
  (let [{: org-group
         : org-key} (require :superorg.helpers.wk)
        {: org_set_property_prompt} (require :superorg.org_extensions.property)]
    [(org-group :p :org-properties (nf-icon 󰐕 :yellow))
     (org-key :pi :org-prop-set org_set_property_prompt (nf-icon 󰐕 :azure))
     (org-key :pp :org-prop-paste org-prop-paste-prompt (nf-icon  :yellow))
     (org-group :m :org-roam (nf-icon  :green))
     (org-group :s :org-sort (nf-icon 󰒺 :grey))
     (org-group :sc :org-sort-children (nf-icon 󱎌 :green))
     (org-group :ss :org-sort-siblings (nf-icon 󰩞 :yellow))
     (org-key :sct :sort-by-title (fn [] (org-sort-children :title)) (nf-icon 󰗴 :azure))
     (org-key :scp :sort-by-priority (fn [] (org-sort-children :priority)) (nf-icon 󰘃 :red))
     (org-key :sck :sort-by-todo-keyword (fn [] (org-sort-children :todo)) (nf-icon  :green))
     (org-key :scd :sort-by-date (fn [] (org-sort-children :date)) (nf-icon  :blue))
     (org-key :sst :sort-by-title (fn [] (org-sort-siblings :title)) (nf-icon 󰗴 :azure))
     (org-key :ssp :sort-by-priority (fn [] (org-sort-siblings :priority)) (nf-icon 󰘃 :red))
     (org-key :ssk :sort-by-todo-keyword (fn [] (org-sort-siblings :todo)) (nf-icon  :green))
     (org-key :ssd :sort-by-date (fn [] (org-sort-siblings :date)) (nf-icon  :blue))]))


(lambda setup-keybindings [opts]
  (create_org_autocmd
    (fn [args]
      (let [wk (require :which-key)
            {: to_buffer_bindings} (require :superorg.helpers.which-key)
            keys (get-keys)
            buffered-keys (to_buffer_bindings keys args.buf)]
        (wk.add buffered-keys)))))
