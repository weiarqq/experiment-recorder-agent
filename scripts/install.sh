#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)

SOURCE_AGENT="$REPO_ROOT/agent/model-inference-experiment-recorder.md"
SOURCE_COMMAND="$REPO_ROOT/commands/init-model-inference-memory.json"
TARGET_DIR="${OPENCODE_AGENT_DIR:-$HOME/.config/opencode/agent}"
TARGET_AGENT="$TARGET_DIR/model-inference-experiment-recorder.md"
CONFIG_FILE="${OPENCODE_CONFIG_FILE:-$HOME/.config/opencode/opencode.json}"

if [ ! -f "$SOURCE_AGENT" ]; then
  printf '%s\n' "Agent file not found: $SOURCE_AGENT" >&2
  exit 1
fi

if [ ! -f "$SOURCE_COMMAND" ]; then
  printf '%s\n' "Command file not found: $SOURCE_COMMAND" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp "$SOURCE_AGENT" "$TARGET_AGENT"

if command -v python3 >/dev/null 2>&1; then
  python3 "$REPO_ROOT/scripts/install-command.py" "$CONFIG_FILE" "$SOURCE_COMMAND"
else
  printf '%s\n' "python3 was not found, so the opencode command was not installed automatically." >&2
  printf '%s\n' "Manually merge commands/init-model-inference-memory.json into the 'command' object in: $CONFIG_FILE" >&2
fi

printf '%s\n' "Installed: $TARGET_AGENT"
printf '%s\n' "Input command: /init-model-inference-memory"
printf '%s\n' "Restart opencode for the new subagent to be loaded."
