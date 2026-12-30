(import-macros {: mixed-table} :macros)

(lambda wk-key [keys desc action icon]
  (mixed-table [keys action]
   {: desc
    : icon}))

(lambda wk-group [keys name icon ?opts]
  (let [group (mixed-table [keys]
                {:group name
                 : icon})]
    (if ?opts
      (vim.tbl_extend :force group ?opts)
      group)))

(lambda wk-icon [icon-str color]
  {:icon icon-str
   : color})

(lambda hydra-mode [prefix]
  (let [{: show} (require :which-key)]
    (show {:keys prefix :loop true})))

(lambda org-key [keys desc action icon]
  (let [{: get_prefix} (require :superorg.config)
        prefix (get_prefix)
        k (.. prefix keys)]
    (wk-key k desc action icon)))

(lambda org-group [keys name icon ?opts]
  (let [{: get_prefix} (require :superorg.config)
        prefix (get_prefix)
        k (.. prefix keys)]
    (wk-group k name icon ?opts)))

(lambda to-buffer-bindings [bindings buf]
  (let [{: to_buffer_bindings} (require :superorg.helpers.bindings)]
    (to_buffer_bindings bindings buf)))

;; Easier names for calling from Lua
(local wk_key wk-key)
(local wk_group wk-group)
(local hydra_mode hydra-mode)
(local org_key org-key)
(local org_group org-group)
(local wk_icon wk-icon)
(local to_buffer_bindings to-buffer-bindings)

{: wk_key
 : wk-key
 : wk_group
 : wk-group
 : wk-icon
 : wk_icon
 : hydra_mode
 : hydra-mode
 : to-buffer-bindings
 : to_buffer_bindings
 : org_key 
 : org-key
 : org_group
 : org-group}

