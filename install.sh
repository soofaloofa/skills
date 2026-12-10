#!/usr/bin/env bash
# Install grill-me into ~/.claude without the plugin system.
#   ./install.sh            install
#   ./install.sh uninstall  remove
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"

install() {
  mkdir -p "$CLAUDE_DIR/skills"
  rm -rf "$CLAUDE_DIR/skills/grill-me"
  cp -R "$SRC/skills/grill-me" "$CLAUDE_DIR/skills/grill-me"
  echo "Installed to $CLAUDE_DIR. Restart Claude Code to pick up the changes."
}

uninstall() {
  rm -rf "$CLAUDE_DIR/skills/grill-me"
  echo "Uninstalled from $CLAUDE_DIR."
}

case "${1:-install}" in
  install) install ;;
  uninstall) uninstall ;;
  *) echo "usage: $0 [install|uninstall]" >&2; exit 1 ;;
esac
