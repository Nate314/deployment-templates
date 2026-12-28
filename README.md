# deployment-templates

Shared GitHub Actions workflows for the sites and backends under nathangawith.com.

## firebase-hosting.yml

Builds a site repo and deploys it to its Firebase Hosting site: live on push to the default branch, a 7-day preview
channel on pull requests. Usage is in the comment at the top of the file.

Only repos listed in `sites.json` can deploy, each only to its own site, and only with a `firebase.json` that passes
`firebase-json.jq`: no deploy hooks, and no rewrites to backends other than the site's own Cloud Run service, if `sites.json`
names one. `tests/run.sh` checks that with the files next to it. `sites.json` is written by Terraform in the private
`nathangawith-infra` repo; do not edit it by hand. Google Cloud accepts deploy credentials only from this workflow on
`master`, so changes here affect every site.

## container-image.yml

Builds an app's container image after a merge to `master`, and pushes it to the registry that the machine at Google fetches
from. If `images.json` names a Cloud Run service for the repo, the workflow starts the image there as well. Usage is in the
comment at the top of the file; what runs on the machine is in the private `home-backends` repo.

Only repos listed in `images.json` can push, each only its own image. `images.json` is written by Terraform too, and Google
Cloud accepts push credentials only from this workflow on `master`, for a run on `master` of the calling repo.
