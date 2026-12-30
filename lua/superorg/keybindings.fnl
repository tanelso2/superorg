(import-macros {: icon} :macros)

(local {: vim} _G)

(lambda prompt-or-abort [opts action]
  (let [{: nil?} (require :nfnl.core)]
    (vim.ui.input opts 
      (fn [value]
        (if (nil? value)
          (vim.notify "Prompt returned nil, aborting" vim.log.levels.INFO)
          (action value))))))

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
         : org-key
         : wk-icon} (require :superorg.helpers.wk)
        {: org_set_property_prompt} (require :superorg.org_extensions.property)]
    [(org-group :p :org-properties (wk-icon (icon 󰐕) :yellow))
     (org-key :pi :org-prop-set org_set_property_prompt (wk-icon (icon 󰐕) :azure))
     (org-key :pp :org-prop-paste org-prop-paste-prompt (wk-icon (icon ) :yellow))
     (org-group :m :org-roam (wk-icon (icon ) :green))
     (org-group :s :org-sort (wk-icon (icon 󰒺) :grey))
     (org-group :sc :org-sort-children (wk-icon (icon 󱎌) :green))
     (org-group :ss :org-sort-siblings (wk-icon (icon 󰩞) :yellow))
     (org-key :sct :sort-by-title (fn [] (org-sort-children :title)) (wk-icon (icon 󰗴) :azure))
     (org-key :scp :sort-by-priority (fn [] (org-sort-children :priority)) (wk-icon (icon 󰘃) :red))
     (org-key :sck :sort-by-todo-keyword (fn [] (org-sort-children :todo)) (wk-icon (icon ) :green))
     (org-key :scd :sort-by-date (fn [] (org-sort-children :date)) (wk-icon (icon ) :blue))
     (org-key :sst :sort-by-title (fn [] (org-sort-siblings :title)) (wk-icon (icon 󰗴) :azure))
     (org-key :ssp :sort-by-priority (fn [] (org-sort-siblings :priority)) (wk-icon (icon 󰘃) :red))
     (org-key :ssk :sort-by-todo-keyword (fn [] (org-sort-siblings :todo)) (wk-icon (icon ) :green))
     (org-key :ssd :sort-by-date (fn [] (org-sort-siblings :date)) (wk-icon (icon ) :blue))]))


(lambda setup-keybindings [opts]
  (vim.api.nvim_create_autocmd 
    :FileType 
    {:pattern :org
     :callback
     (fn [args]
       (let [wk (require :which-key)
             {: to-buffer-bindings} (require :superorg.helpers.wk)
             keys (get-keys opts)
             notify (require :nfnl.notify)
             buffered-keys (to-buffer-bindings keys args.buf)]
         (notify.info buffered-keys)
         (wk.add buffered-keys)))}))

{: setup-keybindings}
