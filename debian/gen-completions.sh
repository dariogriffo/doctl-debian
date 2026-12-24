#!/bin/sh
# Generate doctl's shell completions into a package root.
#
# Usage: gen-completions.sh <doctl-binary> <package-root>
#
# Used by build_debian.sh (Docker path) and debian/rules (source path), so the
# two packages ship identical completions. They come from cobra and are the
# same for every architecture.
set -eu

DOCTL=$1
ROOT=$2

# Keep doctl's config directory out of the builder's home, and make sure no
# release lookup runs (only a bare "doctl" does one, but be explicit).
FAKE_HOME=$(mktemp -d)
trap 'rm -rf "$FAKE_HOME"' EXIT
run() {
    HOME="$FAKE_HOME" XDG_CONFIG_HOME="$FAKE_HOME/.config" DOCTL_NO_UPDATE_CHECK=1 "$DOCTL" "$@"
}

BASH_DIR="$ROOT/usr/share/bash-completion/completions"
ZSH_DIR="$ROOT/usr/share/zsh/vendor-completions"
FISH_DIR="$ROOT/usr/share/fish/vendor_completions.d"
mkdir -p "$BASH_DIR" "$ZSH_DIR" "$FISH_DIR"

run completion bash > "$BASH_DIR/doctl"
run completion zsh > "$ZSH_DIR/_doctl"
run completion fish > "$FISH_DIR/doctl.fish"

# Fail loudly if a generator printed nothing useful.
grep -q '__start_doctl doctl$' "$BASH_DIR/doctl"
grep -q '^#compdef doctl$' "$ZSH_DIR/_doctl"
grep -q '^complete -c doctl ' "$FISH_DIR/doctl.fish"

chmod 644 "$BASH_DIR/doctl" "$ZSH_DIR/_doctl" "$FISH_DIR/doctl.fish"
