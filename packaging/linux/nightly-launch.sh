#!/bin/sh
# Nightly launcher generated from the shared nightly-launcher.sh.in template. Do not edit:
# the shared nightly producer accepts this file only byte for byte as rendered for the app.
set -eu
dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
readonly dir
target="$dir/motioncraft-bin"
readonly target
profile_root="${XDG_DATA_HOME:-$HOME/.local/share}/app.motioncraft.editor.nightly"
readonly profile_root
case "${1-}" in
  # The launcher passes its own profile and per-install root; the app validates the pair.
  --launch-profile) exec "$target" "$@" ;;
  --version | -V) exec "$target" --launch-profile nightly-v1 --profile-root "$profile_root" --version ;;
esac
exec "$target" --launch-profile nightly-v1 --profile-root "$profile_root" -- "$@"
