#!/usr/bin/env bash
# Install grill-me and ralph-loop into ~/.claude without the plugin system.
#   ./install.sh            install
#   ./install.sh uninstall  remove
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
RALPH_SRC="$SRC/plugins/ralph-loop"
RALPH_DIR="$CLAUDE_DIR/ralph-loop"
SETTINGS="$CLAUDE_DIR/settings.json"
HOOK_CMD="bash \"$RALPH_DIR/hooks/stop-hook.sh\""

command -v python3 >/dev/null || { echo "python3 is required to edit settings.json" >&2; exit 1; }

# Add or remove the ralph-loop Stop hook in settings.json.
edit_settings() {
  python3 -I - "$SETTINGS" "$HOOK_CMD" "$1" <<'PY'
import json, os, sys
path, cmd, action = sys.argv[1:4]
data = json.load(open(path)) if os.path.exists(path) else {}
stop = data.setdefault("hooks", {}).setdefault("Stop", [])
def has(entry):
    return any(h.get("command") == cmd for h in entry.get("hooks", []))
stop[:] = [e for e in stop if not has(e)]
if action == "add":
    stop.append({"hooks": [{"type": "command", "command": cmd}]})
if not stop:
    del data["hooks"]["Stop"]
if not data["hooks"]:
    del data["hooks"]
os.makedirs(os.path.dirname(path), exist_ok=True)
json.dump(data, open(path, "w"), indent=2)
open(path, "a").write("\n")
PY
}

install() {
  mkdir -p "$CLAUDE_DIR/skills" "$CLAUDE_DIR/commands" "$RALPH_DIR/hooks" "$RALPH_DIR/scripts"

  rm -rf "$CLAUDE_DIR/skills/grill-me"
  cp -R "$SRC/skills/grill-me" "$CLAUDE_DIR/skills/grill-me"

  cp "$RALPH_SRC"/hooks/stop-hook.sh "$RALPH_DIR/hooks/"
  cp "$RALPH_SRC"/scripts/setup-ralph-loop.sh "$RALPH_DIR/scripts/"
  chmod +x "$RALPH_DIR"/hooks/stop-hook.sh "$RALPH_DIR"/scripts/setup-ralph-loop.sh

  # Commands reference ${CLAUDE_PLUGIN_ROOT}, which only exists inside a plugin.
  for f in "$RALPH_SRC"/commands/*.md; do
    sed "s|\${CLAUDE_PLUGIN_ROOT}|$RALPH_DIR|g" "$f" > "$CLAUDE_DIR/commands/$(basename "$f")"
  done

  edit_settings add
  echo "Installed to $CLAUDE_DIR. Restart Claude Code to pick up the changes."
}

uninstall() {
  rm -rf "$CLAUDE_DIR/skills/grill-me" "$RALPH_DIR"
  for f in "$RALPH_SRC"/commands/*.md; do
    rm -f "$CLAUDE_DIR/commands/$(basename "$f")"
  done
  [ -f "$SETTINGS" ] && edit_settings remove
  echo "Uninstalled from $CLAUDE_DIR."
}

case "${1:-install}" in
  install) install ;;
  uninstall) uninstall ;;
  *) echo "usage: $0 [install|uninstall]" >&2; exit 1 ;;
esac
