# acquacotta-base

The base image Acquacotta ([crunchtools/acquacotta](https://github.com/crunchtools/acquacotta))
builds FROM: UBI 10 with Python 3.12 and pip, Apache httpd, and systemd as PID 1.
It carries none of Acquacotta's code, Python packages, Apache config or units;
the app's own image installs those from its own lockfile.

Published as `quay.io/crunchtools/acquacotta-base`. It moved here from
acquacotta's `Containerfile.base` (history kept) so the base is built, scanned
and published by its own pipeline, ahead of the app that builds on it.

## Build

    podman build -t acquacotta-base .
    tests/image/contract.sh acquacotta-base base

The release's image job builds it, scans it, checks `tests/image/base.expect`,
boots it under systemd with httpd up, and only then publishes.

## License

AGPL-3.0-or-later.
