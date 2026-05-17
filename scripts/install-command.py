#!/usr/bin/env python3
import json
import os
import sys


def main() -> int:
    if len(sys.argv) != 3:
        print("Usage: python3 scripts/install-command.py <opencode.json> <command.json>", file=sys.stderr)
        return 1

    config_path = sys.argv[1]
    command_path = sys.argv[2]

    with open(command_path, "r", encoding="utf-8") as command_file:
        command_config = json.load(command_file)

    for command in command_config.values():
        if "template" not in command and "prompt" in command:
            command["template"] = command.pop("prompt")

    config = {"$schema": "https://opencode.ai/config.json"}
    if os.path.exists(config_path):
        with open(config_path, "r", encoding="utf-8") as config_file:
            config = json.load(config_file)

    config.setdefault("$schema", "https://opencode.ai/config.json")
    existing_commands = config.get("command", {})
    for command in existing_commands.values():
        if "template" not in command and "prompt" in command:
            command["template"] = command.pop("prompt")

    config["command"] = {
        **existing_commands,
        **command_config,
    }

    os.makedirs(os.path.dirname(config_path), exist_ok=True)
    with open(config_path, "w", encoding="utf-8") as config_file:
        json.dump(config, config_file, indent=2)
        config_file.write("\n")

    print(f"Installed command into: {config_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
