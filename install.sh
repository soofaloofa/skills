#!/usr/bin/env bash
# Install every skill in skills/ into ~/.claude without the plugin system.
#   ./install.sh            install
#   ./install.sh uninstall  remove
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"

install() {
  mkdir -p "$CLAUDE_DIR/skills"
  for d in "$SRC"/skills/*/; do
    name="$(basename "$d")"
    rm -rf "$CLAUDE_DIR/skills/$name"
    cp -R "$d" "$CLAUDE_DIR/skills/$name"
  done
  echo "Installed to $CLAUDE_DIR. Restart Claude Code to pick up the changes."
}

uninstall() {
  for d in "$SRC"/skills/*/; do
    rm -rf "$CLAUDE_DIR/skills/$(basename "$d")"
  done
  echo "Uninstalled from $CLAUDE_DIR."
}

case "${1:-install}" in
  install) install ;;
  uninstall) uninstall ;;
  *) echo "usage: $0 [install|uninstall]" >&2; exit 1 ;;
esac
