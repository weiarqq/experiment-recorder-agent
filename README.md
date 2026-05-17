# Model Inference Experiment Recorder

An opencode subagent for recording and retrieving model inference optimization experiments across sessions.

It helps engineering teams avoid repeated work by keeping project-local memory for:

- Benchmarks
- Profiling
- Kernel and operator analysis
- Graph export and graph transformation records
- Regression tracking
- Failed experiments and avoided approaches
- Baselines, conclusions, artifacts, commands, and next steps

The agent is hardware- and runtime-neutral. It can be used for CPU, GPU, NPU, accelerator, embedded, cloud, and local inference optimization work across runtimes such as PyTorch, ONNX Runtime, OpenVINO, TensorRT, TensorRT-LLM, llama.cpp, vLLM, IPEX, TVM, XLA, oneDNN, MLC, Core ML, DirectML, Vulkan, Metal, ROCm, CUDA, OpenCL, oneAPI, WebGPU, and custom kernels.

## Repository Contents

```text
agent/model-inference-experiment-recorder.md
commands/init-model-inference-memory.json
scripts/install.sh
scripts/init-project-memory.sh
templates/index.md
templates/example.experiments.jsonl
docs/deployment.md
docs/experiment-format.md
```

## Quick Install

From this repository:

```sh
sh scripts/install.sh
```

Then restart opencode. opencode loads agent and command configuration at startup and does not hot-reload them.

After installation, initialize experiment memory from the opencode input box with:

```text
/init-model-inference-memory
```

## Manual Install

Copy the agent file into your global opencode agent directory:

```sh
mkdir -p ~/.config/opencode/agent
cp agent/model-inference-experiment-recorder.md ~/.config/opencode/agent/
```

Then merge `commands/init-model-inference-memory.json` into the `command` object in `~/.config/opencode/opencode.json`. opencode commands use the `template` field.

Then restart opencode.

## Project Memory Initialization

Preferred opencode input command:

```text
/init-model-inference-memory
```

Shell fallback:

Inside a project where you want to track inference optimization experiments:

```sh
sh /path/to/model-inference-experiment-recorder/scripts/init-project-memory.sh
```

Or specify a project path:

```sh
sh /path/to/model-inference-experiment-recorder/scripts/init-project-memory.sh /path/to/project
```

This creates:

```text
.opencode/experiments/model-inference/
  index.md
  experiments.jsonl
  artifacts/
```

The subagent can also create this structure when asked to record an experiment.

## How To Use

Ask opencode to use the subagent when recording or querying inference optimization experiments.

Example prompts:

```text
Use model-inference-experiment-recorder to record this benchmark result.
```

```text
Ask model-inference-experiment-recorder whether we already profiled int8 ONNX Runtime on this model.
```

```text
Use model-inference-experiment-recorder to summarize known regressions for TensorRT FP16 batch size 8.
```

```text
Before I try another kernel fusion experiment, check the model inference experiment history for similar attempts.
```

## Storage Model

The subagent definition is installed globally, but experiment data is stored in each project:

```text
<project>/.opencode/experiments/model-inference/
```

This keeps records portable with the project and prevents unrelated projects from sharing noisy experiment history.

## Design Principles

- Append-only experiment history.
- Human-readable index plus machine-readable JSONL.
- Record failures and inconclusive results.
- Separate facts, hypotheses, and conclusions.
- Keep artifact storage lightweight by recording paths and summaries instead of copying large files.
- Prefer quick lookup before repeating expensive benchmark or profiling work.

## Sharing With Other Users

Clone or copy this repository, then run:

```sh
sh scripts/install.sh
```

Each user must restart opencode after installation.

## Uninstall

Remove the installed agent file:

```sh
rm ~/.config/opencode/agent/model-inference-experiment-recorder.md
```

Then restart opencode.

Also remove `command.init-model-inference-memory` from `~/.config/opencode/opencode.json` if you installed the input command.

Project experiment records are not removed automatically.
