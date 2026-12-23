#!/usr/bin/env bash
set -euo pipefail

# $HOME is read-only in this sandbox, so keep lake's cache dir inside the repo.
export XDG_CACHE_HOME="$PWD/.cache-home"

# Verify the worktree is clean
if ! [ -z "$(git status --porcelain)" ]; then
  echo "The working tree is not clean. Commit changes or discard if temporary."
  exit 1
fi

# Verify all .lean files are imported (the root file has a copyright header, which mk_all --check alone does not know).
scripts/check_root_imports.sh PadicLogVolume || exit 1

# Fetch build cache
lake exe cache get

# Verify everything builds.
lake build --wfail
