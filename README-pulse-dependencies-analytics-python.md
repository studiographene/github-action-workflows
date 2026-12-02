# Purpose

Studiographene Pulse Dependencies Analytics Reporting for Python repositories.

The Python counterpart of [pulse-dependencies-analytics](README-pulse-dependencies-analytics.md). It lists the repository's direct Python dependencies and its Python version, and uploads them as the `pulse-version-upgrades-report` artifact that [Pulse](https://pulse.studiographene.com) reads for the Version Upgrades metric. Each dependency is marked `"ecosystem": "pypi"`, so Pulse looks it up on PyPI.

`python-ci.yml` already runs this workflow (job `pulse_version_upgrades`) when a pull request is merged into `dev_test_branch`. Call it directly only if you do not use `python-ci.yml`.

# What it reads

| File | What is read |
| --- | --- |
| `requirements*.txt`, `requirements*.in` | Each requirement. Options (`-r`, `-c`, `--index-url`), editable installs (`-e`), local paths and URLs are left out |
| `pyproject.toml` | `[project]` dependencies and optional dependencies, `[dependency-groups]`, `[tool.uv] dev-dependencies`, Poetry dependencies and groups. The project's own package is left out |
| `Pipfile` | `[packages]` and `[dev-packages]` |
| `uv.lock`, `poetry.lock`, `Pipfile.lock` | The exact installed version of each dependency |
| `.python-version`, `runtime.txt`, `Pipfile` `[requires]`, `requires-python` | The Python version, in that order of preference |

- A dependency takes its exact version from the nearest lock file, in its own directory or above. Without a lock file, its version range is sent as written (for example `>=2.0,<3`) and Pulse compares its lower bound.
- A dependency with no version and no lock file is left out, as there is nothing to compare.
- Virtual environments, `node_modules`, build output and caches are not searched.
- Every skipped dependency is listed in the job log. A file that cannot be read gives a warning and does not fail the job.

> Commit your lock file. Without one, Pulse only sees version ranges, which can make a library look further behind than the installed version is.

# Workflow Inputs

| Name                  | Description                                                                                    | Required | Default |
| --------------------- | ---------------------------------------------------------------------------------------------- | -------- | ------- |
| `working_directory`   | Directory to scan for Python dependency files, relative to the repository root                 | no       | `.`     |
| `before_step_command` | Command to execute at the start of the job                                                     | no       |         |
| `after_step_command`  | Command to execute at the end of the job                                                       | no       |         |

# Limitations

- A repository that also sends a Node `pulse-version-upgrades-report` in the same run cannot send this one: artifact names must be unique within a run, and Pulse replaces a repository's whole library list with each report. Repositories with both Node and Python dependencies are not supported yet.

## How To setup:

Pulse reads the report only from a run started by a merged pull request, so the workflow must run on `pull_request` `closed` events.

```yaml
name: StudioGraphene-Dependency-Analytics

on:
  pull_request:
    types: [closed]
    branches: [<enter-branch-name>]

jobs:
  call_workflow:
    if: ${{ github.event.pull_request.merged == true }}
    uses: studiographene/github-action-workflows/.github/workflows/pulse-dependencies-analytics-python.yml@master # if you want alternatively pin to tag version version
    secrets: inherit
```
