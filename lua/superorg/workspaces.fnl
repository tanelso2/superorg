(lambda primary-dir [opts]
  (. opts.workspaces
     (or opts.primary_workspace :Notes)))

(lambda all-directories [workspaces]
  (icollect [_ path (pairs workspaces)]
    path))
  
{: primary-dir
 : all-directories}  
