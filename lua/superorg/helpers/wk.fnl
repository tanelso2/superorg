(lambda wk-key [keys desc action icon]
  {0 keys
   1 action
   : desc
   : icon})

(lambda wk-group [keys name icon ?opts]
  (vim.tbl_extend :force {0 keys :group name : icon} (or opts {})))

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
    (wk-group k name icon opts)))

;; Easier names for calling from Lua
(local wk_key wk-key)
(local wk_group wk-group)
(local hydra_mode hydra-mode)
(local org_key org-key)
(local org_group org-group)

{: wk_key
 : wk-key
 : wk_group
 : wk-group
 : hydra_mode
 : hydra-mode
 : org_key 
 : org-key
 : org_group
 : org-group}

