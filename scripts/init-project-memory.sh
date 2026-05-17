#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
PROJECT_ROOT="${1:-$(pwd)}"
MEMORY_DIR="$PROJECT_ROOT/.opencode/experiments/model-inference"

mkdir -p "$MEMORY_DIR/artifacts"

if [ ! -f "$MEMORY_DIR/index.md" ]; then
  cp "$REPO_ROOT/templates/index.md" "$MEMORY_DIR/index.md"
fi

if [ ! -f "$MEMORY_DIR/experiments.jsonl" ]; then
  : > "$MEMORY_DIR/experiments.jsonl"
fi

printf '%s\n' "Initialized model inference experiment memory: $MEMORY_DIR"
