# scalable-cli-deb

Debian packaging for the [Scalable Capital CLI](https://github.com/ScalableCapital/scalable-cli)
(`sc`), for `amd64` and `arm64`.

> **Not an official package.** This repository is not affiliated with or
> endorsed by Scalable Capital. Upstream treats packages from third-party
> package managers as not distributed by Scalable Capital.

Nothing is compiled. The package contains the unmodified binary from the
official, signed GitHub release:

- The repository holds only `debian/`. The release files are downloaded by
  `debian/import-release` and are never committed.
- **Every build verifies:**
  - the checksum manifest against Scalable Capital's minisign release key,
    pinned in [`debian/upstream/minisign.pub`](../debian/upstream/minisign.pub)
  - the release tarball against that manifest
- The binary is installed byte for byte as released, to `/usr/bin/sc`.

## Usage

Requirements: `curl`, `minisign`, `python3`, `devscripts` and `debhelper`.

```bash
debian/import-release            # list the available releases
debian/import-release 1.1.0      # download, verify, create the orig tarball,
                                 # and add a changelog entry for a new version
dpkg-buildpackage -us -uc        # build; the .deb ends up in ../
sudo apt install ../scalable-cli_1.1.0-1_amd64.deb
```

Build on an `arm64` machine to get the `arm64` package. See
[`debian/README.source`](../debian/README.source) for details.

## License

The packaging in `debian/` is licensed under the Apache License 2.0. The
packaged software belongs to Scalable Capital and is distributed under its
own license terms. The licenses of the crates bundled in the binary are
installed to `/usr/share/doc/scalable-cli/`.
