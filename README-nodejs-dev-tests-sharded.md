# Purpose

A standalone reusable workflow that runs **Vitest** developer tests split across N parallel shards, then merges the blob reports and coverage in one job.

It is separate from `nodejs-ci.yml` so that only repositories with large test suites pay for the extra jobs. Call it **in addition to** `nodejs-ci.yml` and set `run_dev_test: false` there, so the developer tests do not run twice.

# How it works

1. `prepare`: validates `dev_test_shards` and `package_manager`, and builds the shard matrix.
2. `shard` (x N): runs `<package_manager> run test --shard=i/N --reporter=blob` (with `--` before the flags for npm only) and uploads the blob report.
3. `merge`: downloads all blob reports and runs `vitest --merge-reports --coverage`. It then runs the same coverage threshold check, PR comment and Pulse steps as `nodejs-ci.yml`. It fails if any shard did not succeed.

# Workflow Inputs

| Name | Description | Required | Default |
| --- | --- | --- | --- |
| dev_test_shards | Number of parallel shards, an integer from 1 to 16. | no | `4` |
| job_runner | Runner for the shard and merge jobs. | no | `ubuntu-latest` |
| package_manager | `npm`, `yarn` or `pnpm`. | no | `npm` |
| developer_tests_container_image | Container image for the shard and merge jobs. It must contain `/root/generate-dev-test-coverage-report.cjs`. Use a `ghcr.io` image: it is pulled with the workflow `GITHUB_TOKEN`. Anonymous pulls from public registries (for example `public.ecr.aws`) can hit rate limits, because every shard pulls the image in parallel. | no | `ghcr.io/studiographene/ci:node-20-buster-slim-v5` |
| dev_test_branch | Comma separated branches to run the tests on. | no | `dev` |
| dev_test_node_options | `NODE_OPTIONS` for the test and merge steps. | no | `--max-old-space-size=4096` |
| dev_test_shard_args | Arguments appended to the test script on each shard, in addition to `--shard=i/N`. Coverage must be enabled by your `test` script (for example `vitest run --coverage`) or added here as `--coverage`, but not both, because Vitest rejects a duplicate `--coverage` flag. | no | `--reporter=blob` |
| dev_test_blob_directory | Directory where Vitest writes the blob reports, uploaded by each shard and restored in the merge job. | no | `.vitest/blob` |
| dev_test_merge_command | Command that merges blob reports and produces coverage. | no | `vitest --merge-reports --coverage` via `npx` (npm) or `exec` (yarn, pnpm) |
| dev_test_coverage_report_directory | Location of the merged coverage report. | no | `coverage` |
| send_dev_test_coverage_report_to_pulse | Send the coverage report to Pulse. | no | `false` |
| developer_tests_before_step_command | Command run at the start of each shard and the merge job. | no | `""` |
| developer_tests_after_step_command | Command run at the end of the merge job. | no | `""` |

Secrets: `NPM_TOKEN` (optional, falls back to `GITHUB_TOKEN`) and `PULSE_HMAC_SECRET` (needed only for Pulse).

# Repository requirements

- Vitest, with a `test` script in `package.json` that accepts extra arguments.
- The Vitest config must output the `json-summary` coverage reporter (producing `coverage/coverage-summary.json`) and the report format your PR comment uses.
- Coverage thresholds must be disabled inside the shards, because each shard sees only partial coverage. The `COVERAGE_THRESHOLD` repository variable is checked on the merged result.
- The exact Vitest flags for blob reports and coverage merging depend on your Vitest version. If the defaults do not suit it, override `dev_test_shard_args` and `dev_test_merge_command`.

> Each shard repeats checkout and dependency install, so total billed minutes increase even though wall-clock time drops.

# Usage

#### ci.yml

```yaml
name: CI

on:
  pull_request: {}
  issue_comment:

jobs:
  ci:
    uses: studiographene/github-action-workflows/.github/workflows/nodejs-ci.yml@master
    with:
      package_manager: pnpm
      run_dev_test: false    # developer tests run in the sharded workflow below
    secrets: inherit

  tests:
    uses: studiographene/github-action-workflows/.github/workflows/nodejs-dev-tests-sharded.yml@master
    with:
      package_manager: pnpm
      dev_test_shards: 4
      dev_test_branch: dev
    secrets: inherit
```
