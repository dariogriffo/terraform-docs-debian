#!/bin/sh
# Generate terraform-docs' shell completions into a package root.
#
# Usage: gen-completions.sh <terraform-docs-binary> <package-root>
#
# Used by build_debian.sh (Docker path) and debian/rules (source path), so the
# two packages ship identical completions. Upstream ships none in its release
# tarballs; "terraform-docs completion <shell>" prints cobra's scripts.
set -eu

TFDOCS=$1
ROOT=$2

# Keep anything terraform-docs might read or write out of the builder's home.
FAKE_HOME=$(mktemp -d)
trap 'rm -rf "$FAKE_HOME"' EXIT
run() {
    HOME="$FAKE_HOME" XDG_CACHE_HOME="$FAKE_HOME/.cache" XDG_CONFIG_HOME="$FAKE_HOME/.config" \
        "$TFDOCS" "$@"
}

BASH_DIR="$ROOT/usr/share/bash-completion/completions"
ZSH_DIR="$ROOT/usr/share/zsh/vendor-completions"
FISH_DIR="$ROOT/usr/share/fish/vendor_completions.d"
mkdir -p "$BASH_DIR" "$ZSH_DIR" "$FISH_DIR"

run completion bash > "$BASH_DIR/terraform-docs"
run completion zsh  > "$ZSH_DIR/_terraform-docs"
run completion fish > "$FISH_DIR/terraform-docs.fish"

# Fail loudly if the output is empty or not what the shells expect.
grep -q '__start_terraform-docs terraform-docs$' "$BASH_DIR/terraform-docs"
grep -q '^#compdef terraform-docs$' "$ZSH_DIR/_terraform-docs"
grep -q '^complete -c terraform-docs ' "$FISH_DIR/terraform-docs.fish"

chmod 644 "$BASH_DIR/terraform-docs" "$ZSH_DIR/_terraform-docs" "$FISH_DIR/terraform-docs.fish"
