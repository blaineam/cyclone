# Security Audit

- **Last audit:** 2026-12-09 (AI-assisted, Claude, iterative loop)
- **Audited commit:** a97d73fddb743a024e1433c4114a3fd2fb073f0a
- **Result:** clean with accepted risks
- **Method:** see AUDIT-PROMPT.md template (checklist + fix-until-clean loop)

## Findings fixed
| # | Severity | Area | Summary | Fix commit |
|---|----------|------|---------|------------|
| 1 | Medium | Supply chain | Dockerfile downloaded the rclone binary over plain HTTP with no integrity check (a network attacker could swap the binary that runs with the user's cloud credentials). Now fetched over HTTPS and verified against the published SHA256SUMS for the pinned-at-build version. | a97d73f |
| 2 | Low | Data exposure | `entrypoint.sh` copied the whole environment (which can hold rclone credentials) into `/etc/environment` with default world-readable mode; now created with umask 077. | a97d73f |
| 3 | Low | Hardening | `entrypoint.sh` was copied with mode 777; now 755. | a97d73f |
| 4 | Low | CI | `actions/checkout` was pinned to a mutable tag; pinned to a commit SHA. Workflow now has `permissions: contents: read`, and PR runs no longer log in to Docker Hub or push an image. | a97d73f |

## Accepted risks (do not re-raise)
- The container runs as root: cron, flock and FUSE need it.
- `EXTRAFLAGS`, `PLAN`, `SOURCE`, `TARGET` are expanded into the cron command line. They are operator-supplied environment, the same trust level as the container config.
- Base image `alpine` is tracked by tag; Dependabot proposes updates for review.

## Owner action required
- The Dockerfile change could not be built locally (Docker daemon not running); the checksum logic was checked against the live SHA256SUMS. Audit commits carry `[ci skip]` so no unverified image is pushed to Docker Hub: build and push when ready.
- History scan found no secrets. Docker Hub credentials are only referenced as `secrets.*`.

## History
| Date | Commit | Passes | Result |
|------|--------|--------|--------|
| 2026-12-09 | a97d73f | 2 | clean with accepted risks |
