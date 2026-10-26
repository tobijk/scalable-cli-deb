#!/bin/sh -e
#
# Run by the Aeltra build system (debian-build-package) in the build
# container, before it packs the orig tarball and installs the build
# dependencies. The repository holds only debian/, so the release files
# are fetched and verified here, as debian/import-release does for a
# local build. The tools the import needs are not in the build image.
#
# Both architectures' tarballs are fetched; debian/rules picks the one
# for the architecture being built.
#

version=$(dpkg-parsechangelog -S Version | sed 's/^[0-9]*://; s/-.*//')

missing=""
for tool in curl minisign; do
    command -v "$tool" >/dev/null || missing="$missing $tool"
done

if [ -n "$missing" ]; then
    apt-get -qy update
    apt-get -qy install --no-install-recommends ca-certificates $missing
fi

debian/import-release "$version"

# The import also writes the orig tarball a local build uses. The build
# system makes its own from the tree, under its stamped version, and
# publishes every file it finds next to it, so this one must go.
rm -f "../scalable-cli_${version}.orig.tar.gz"
