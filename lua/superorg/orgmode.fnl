(local {: concat} (require :nfnl.core))

(lambda states->org_todo_keywords [states]
  (concat
    (icollect [_ v (ipairs states.todo)]
      (.. v.name "(" v.shortcut ")"))
    [:|]
    (icollect [_ v (ipairs states.complete)]
      (.. v.name "(" v.shortcut ")"))))

(lambda states->org_todo_keyword_faces [states]
  (collect [_ v (ipairs (concat states.todo states.complete))]
    (let [key v.name
          face (.. ":foreground " v.color " :weight bold")]
      (values key face))))

(lambda orgmode-plugin-opts [opts]
  (let [{: use_vim_ui
         : todo_states
         : use_org_modern_menu
         : org_extra_options} opts
        {: vim} _G
        {: primary-dir
         : all-directories} (require :superorg.workspaces)
        default-opts {:org_log_done :time
                      :org_log_repeat :time
                      :org_log_into_drawer :LOGBOOK
                      :org_ellipsis :…
                      :org_startup_indented true
                      :org_use_property_inheritance false
                      :org_use_tag_inheritance true
                      :org_tags_column -80
                      ; https://nvim-orgmode.github.io/configuration#win_split_mode
                      :win_split_mode :auto
                      :win_border :none
                      :org_id_method :uuid
                      :org_id_link_to_org_use_id true
                      :calendar_week_start_day 0}
        managed-opts {:org_todo_keywords (states->org_todo_keywords todo_states)
                      :org_todo_keyword_faces (states->org_todo_keyword_faces todo_states)
                      :org_capture_templates opts.capture_templates
                      :org_default_notes_file (vim.fs.joinpath (primary-dir opts) :TODO.org)
                      :org_agenda_files (all-directories opts.workspaces)
                      :mappings {:org {:org_set_tags_command "<Leader>oti"}}
                      :hyperlinks {:sources opts.custom_hyperlinks}
                      :ui {:input {: use_vim_ui}
                           :menu (if use_org_modern_menu
                                     {:handler (fn [data]
                                                   (let [Menu (require :org-modern.menu)]
                                                     (-> Menu
                                                       (: :new {})
                                                       (: :open data))))}
                                     {})}}]
    (vim.tbl_extend :force default-opts (or org_extra_options {}) managed-opts)))

{: orgmode-plugin-opts}
