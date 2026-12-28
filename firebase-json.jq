# Passes only a firebase.json that deploys to $site: a single hosting block, no deploy hooks (they would run
# repo code while holding the credential) and no rewrites to backends (Cloud Run, functions). A site may pass requests on to
# its own Cloud Run service, though: $service, or "" when it has none.
def allowed_rewrite:
  del(.source, .glob, .regex)
  | keys == ["destination"] or ($service != "" and . == {run: {serviceId: $service, region: "us-central1"}});

(keys == ["hosting"])
and (.hosting | type == "object")
and .hosting.site == $site
and (.hosting | (has("predeploy") or has("postdeploy")) | not)
and ([.hosting.rewrites[]? | select(allowed_rewrite | not)] | length == 0)
