#!/bin/bash
# Build and test bottles without test-bot, which won't build a formula whose
# dependencies have no bottles, as is now usual on Intel Macs.
#
# Usage: build-bottles.sh <owner/repo> <formula,formula,...>, dependencies first
set -xeuo pipefail
# Keep the dependencies we compiled when uninstalling a formula.
export HOMEBREW_NO_AUTOREMOVE=1

repository=$1
for formula in ${2//,/ }
do
  name=${formula##*/}

  while read -r dependency
  do
    brew list --formula "${dependency}" &>/dev/null || brew install --formula --build-from-source "${dependency}" </dev/null
  done < <(brew deps --formula --topological --include-build "${formula}")

  brew install --formula --build-bottle "${formula}"
  version=$(brew list --formula --versions "${formula}" | awk '{ print $2 }')
  brew bottle --json --root-url="https://github.com/${repository}/releases/download/${name}-${version}" "${formula}"

  # Check that the bottle itself works.
  brew uninstall --formula --force --ignore-dependencies "${formula}"
  brew install --formula ./"${name}--${version}".*.bottle.tar.gz
  brew linkage --test "${formula}"
  brew test "${formula}"
done
