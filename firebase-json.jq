# Passes only a firebase.json that deploys to $site: a single hosting block, no deploy hooks (they would run
# repo code while holding the credential) and no rewrites to backends (Cloud Run, functions).
(keys == ["hosting"])
and (.hosting | type == "object")
and .hosting.site == $site
and (.hosting | (has("predeploy") or has("postdeploy")) | not)
and ([.hosting.rewrites[]? | select(has("destination") | not)] | length == 0)
