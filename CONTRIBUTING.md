# Contributing to cyclone

Thanks for being here. cyclone is a small Docker image for a Synology NAS that runs rclone on a schedule to back up to any cloud storage rclone supports.

Small fixes, bug reports, and good questions are all welcome. You do not need to
ask permission to fix a typo or a clear bug.

## Before you start

- For anything bigger than a small fix (a new feature, a behavior change, a big
  refactor), please **open an issue first** so we can agree on the shape before
  you spend your time.
- Look through existing issues and pull requests in case someone is already on it.
- Be kind. This project follows the [Code of Conduct](CODE_OF_CONDUCT.md).
- Found a security problem? Please do not open a public issue. Follow
  [SECURITY.md](SECURITY.md) instead.

## Building and testing

```bash
docker build -t cyclone .
```

The image is Alpine with rclone, and `entrypoint.sh` writes a crontab that runs rclone once a minute behind a lock. To try a change, build the image and run it with `SOURCE`, `TARGET` and your rclone configuration pointed at a throwaway folder and a test remote, never at data you care about. The settings it reads are the environment variables at the top of the `Dockerfile` (`PLAN`, `TARGET`, `SOURCE`, `BWLIMIT`) plus `EXTRAFLAGS`.

## Code style

Shell scripts are POSIX `sh` where possible. Keep the Dockerfile small, quote your variables, and prefer changes that are safe to run against someone's real backups: nothing that deletes by default.

## Sending a pull request

1. Fork the repository and make a branch from `main`.
2. Keep the change focused. One idea per pull request is much easier to review.
3. Run the checks above and say in the description what you ran.
4. Describe what changed and why, and link the issue if there is one.

I read every pull request. I may ask for changes, and I may sometimes say no to
something that is good but does not fit; I will always tell you why.

## License of your contributions

cyclone is released under the terms in [LICENSE](LICENSE). By opening a pull request you
agree that your contribution is licensed under those same terms. There is no CLA
and no sign-off requirement.

## Reporting bugs

Open an issue and include:

- what you expected, and what happened instead
- the smallest steps that reproduce it
- version or commit, and your OS
- your `PLAN`, `SOURCE`, `TARGET` and `EXTRAFLAGS` (with any keys and secrets removed)
- the relevant lines of container output

Thank you for helping make cyclone better.
