# Deployment Guide

This document explains how to deploy the `model-inference-experiment-recorder` opencode subagent for yourself or another user.

## Prerequisites

- opencode installed and working.
- Shell access to the target user account.
- This repository available on the target machine.

## Install For Current User

Run from the repository root:

```sh
sh scripts/install.sh
```

This copies:

```text
agent/model-inference-experiment-recorder.md
```

to:

```text
~/.config/opencode/agent/model-inference-experiment-recorder.md
```

It also merges this command into `~/.config/opencode/opencode.json` when `python3` is available:

```text
/init-model-inference-memory
```

Restart opencode after installation.

## Install To Custom Locations

Set `OPENCODE_AGENT_DIR` for the agent directory:

```sh
OPENCODE_AGENT_DIR=/custom/opencode/agent sh scripts/install.sh
```

Set `OPENCODE_CONFIG_FILE` for the opencode config file:

```sh
OPENCODE_CONFIG_FILE=/custom/opencode/opencode.json sh scripts/install.sh
```

This is useful for scripted deployments, test environments, or non-standard config locations.

## Manual Install

```sh
mkdir -p ~/.config/opencode/agent
cp agent/model-inference-experiment-recorder.md ~/.config/opencode/agent/
```

Merge `commands/init-model-inference-memory.json` into the `command` object in:

```text
~/.config/opencode/opencode.json
```

opencode commands use the `template` field. Do not rename it to `prompt`.

Restart opencode.

## Initialize Experiment Memory In A Project

Preferred opencode input command:

```text
/init-model-inference-memory
```

Shell fallback from the target project root:

```sh
sh /path/to/model-inference-experiment-recorder/scripts/init-project-memory.sh
```

Or shell fallback from anywhere:

```sh
sh /path/to/model-inference-experiment-recorder/scripts/init-project-memory.sh /path/to/project
```

This creates:

```text
.opencode/experiments/model-inference/index.md
.opencode/experiments/model-inference/experiments.jsonl
.opencode/experiments/model-inference/artifacts/
```

## Verify Installation

After restarting opencode, ask:

```text
Use model-inference-experiment-recorder to explain its storage contract.
```

Expected behavior:

- The subagent knows it stores records under `.opencode/experiments/model-inference/`.
- It describes `index.md`, `experiments.jsonl`, and `artifacts/`.
- It does not claim to be tied to a specific hardware target.

## Team Usage Recommendation

Commit project-local experiment memory when it is useful to share with the team:

```text
.opencode/experiments/model-inference/index.md
.opencode/experiments/model-inference/experiments.jsonl
```

For large traces, graphs, or profile outputs, prefer storing them in a dedicated artifact system and recording their path or URL in `experiments.jsonl`.

## Upgrade

Pull or copy the latest repository version, then rerun:

```sh
sh scripts/install.sh
```

Restart opencode.

Project experiment records are preserved.

## Uninstall

```sh
rm ~/.config/opencode/agent/model-inference-experiment-recorder.md
```

Also remove `command.init-model-inference-memory` from `~/.config/opencode/opencode.json` if you installed the input command.

Restart opencode.

Project experiment records remain in each project until manually removed.
