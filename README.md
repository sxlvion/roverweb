# FIT Rover Team Website (roverv2)

This repository contains the supplied FIT Rover Team website source. The published site is **display-only**: registration controls are disabled, the registration result page does not imply that a submission was accepted, and registrant export is not deployed. No registration database or submission service is configured.

The original PHP sources are retained in the private source repository for reference. They depend on a MySQL schema and event data that were not included in the ZIP and must not be exposed as a public registration service without a database, appropriate validation, and access control. The public artifacts produced by both build scripts exclude PHP, SQL, ZIP archives, and environment files.

## Static build

Run `sh scripts/build-static.sh` to generate the validated publication output in `dist/`. This directory is ignored by Git and is used by the existing hybrid deployment configuration.

## GitHub Pages

Run `sh scripts/build-github-pages.sh` to refresh the static publication output under `docs/`. The script first runs the same validated static build, copies only that output into `docs/`, and adds `.nojekyll` so GitHub serves the files without a Jekyll transformation. Configure GitHub Pages to deploy from branch `main`, folder `/docs`. After the `docs/` changes are committed and pushed, GitHub Pages publishes them; future source updates should run the script and include the refreshed `docs/` output in the push.

The repository is kept private. The Pages website itself is public to anyone with its URL, and publishing from a private repository depends on the GitHub account or organization plan. Do not make this repository public just to enable Pages without the owner's approval.

## Existing Manus hybrid deployment

The Manus deployment configuration routes site pages to static output. `Dockerfile` runs only `deployment/health.js` for the platform health endpoint; it does not serve site content or run PHP. This hybrid setup is separate from GitHub Pages and remains available as a fallback.
