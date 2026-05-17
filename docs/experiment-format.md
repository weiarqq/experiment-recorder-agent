# Experiment Format

The recorder uses a two-layer storage format:

- `index.md` for quick human reading.
- `experiments.jsonl` for append-only structured experiment records.

## Directory Layout

```text
.opencode/experiments/model-inference/
  index.md
  experiments.jsonl
  artifacts/
```

## index.md

The index should stay concise. It is not a full lab notebook. It is a working map of what matters now.

Recommended sections:

```markdown
# Model Inference Optimization Experiments

## Project Context

## Latest Findings

## Active Hypotheses

## Baselines

## Benchmarks

## Profiling

## Kernel And Operator Analysis

## Graph Export And Transformations

## Regressions

## Failed Or Avoided Experiments

## Useful Commands

## Artifact Map
```

## experiments.jsonl

Each line is one JSON object. JSONL is used because it is append-friendly, easy to search, and easy to process with scripts.

Required practical fields:

- `id`
- `timestamp`
- `project`
- `target`
- `category`
- `hypothesis`
- `commands`
- `metrics`
- `result`
- `conclusion`
- `next_steps`
- `tags`

## Categories

Allowed category values:

- `benchmark`
- `profiling`
- `kernel-analysis`
- `graph-export`
- `regression`
- `optimization`
- `validation`
- `environment`
- `observation`

## Results

Allowed result values:

- `success`
- `failed`
- `inconclusive`
- `regression`
- `validation`

## Benchmark Records

Benchmark records should include:

- Warmup run count.
- Measured run count.
- Batch size.
- Input shape or sequence length.
- Precision.
- Runtime.
- Backend and device.
- Exact command.
- Statistic used for reporting.
- Dataset or input policy.

## Profiling Records

Profiling records should include:

- Tool name.
- Sampling or tracing mode.
- Hotspot list.
- Evidence.
- Bottleneck interpretation.
- Artifact paths for traces or summaries.

## Kernel And Operator Analysis Records

Kernel analysis records should include:

- Operator names.
- Kernel names.
- Shapes.
- Dispatch path.
- Fusion status.
- Memory layout or movement.
- Suspected issue.

## Graph Export Records

Graph export records should include:

- Format.
- Export command.
- Export path.
- Optimization passes.
- Notable node, operator, shape, or fusion changes.

## Regression Records

Regression records should include:

- Baseline experiment ID when available.
- Current experiment ID when available.
- Baseline metric.
- Current metric.
- Delta.
- Trigger condition.
- Suspected cause.
- Status.

## Artifact Policy

Do not copy large files by default. Prefer recording:

- Relative or absolute path.
- URL.
- Hash.
- Short summary.
- Command used to regenerate the artifact.

Large files include traces, model files, compiled engine files, kernel dumps, generated graphs, and profiler databases.
