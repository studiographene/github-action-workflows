# Purpose

CI scans workflow for Python code.

# Workflow Inputs

| Name                                              | Description                                                                                                                                                                                                                              | Required | Default         |
| ------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------- | --------------- |
| excluded_jobs <a name="inputs_EXCLUDED_JOBS"></a> | A string of comma separated job IDs that you want to exclude from execution. Job IDs that can be used to exclude `lint,sast,gitleaks,license_scan,dependency_scan,build,docker,pr_agent`.                                                | no       | package_manager |
| docker_build_command                              | Docker build command                                                                                                                                                                                                                     | no       |                 |
| docker_build_image_id                             | Docker image ID as mentioned in docker_build_command                                                                                                                                                                                     | no       | `local:latest`  |
| is_monorepo_with_multi_dockerfile                 | For container scan. Whether it is a monorepo with Dockerfile in differnet directories. If `true` repo will be searched for all the Dockerfile and scan performed on each. To scan only selected Docker file use input `dockerfile_paths` | no       | false           |
| dockerfile_paths:                                 | For container scan. Set of separated Dockerfile paths. Useful when you want scan Dockerfile in selected directories. Example: [./apps/users/Dockerfile, ./apps/account/Dockerfile]                                                       | no       |                 |
| container_scanners:                               | comma-separated list of what security issues to detect (vuln,secret,config)                                                                                                                                                              | no       | `vuln`          |
| container_scan_skip_dirs                          | Comma separated list of directories to skip scanning                                                                                                                                                                                     | no       |                 |
| lint_command                                      | lint command for the project                                                                                                                                                                                                             | no       | `npm run lint`  |
| container_scan_before_step_command                | Command to execute at the start of the container scan                                                                                                                                                                                    | no       |                 |
| container_scan_after_step_command                 | Command to execute at the end of the container scan                                                                                                                                                                                      | no       |                 |
| lint_scan_before_step_command                     | Command to execute at the start of the Lint scan                                                                                                                                                                                         | no       |                 |
| lint_scan_after_step_command                      | Command to execute at the end of the Lint scan                                                                                                                                                                                           | no       |                 |
| python_version                                    | Python version to use in the workflow. Default = 3.9                                                                                                                                                                                     | false    | 3.9             |
| linting_job_runner                                | GitHub action Jobs runtime. For example GitHub default runtimes like ubuntu-latest or you custome runtime. Default = ubuntu-latest                                                                                                       | false    | ubuntu-latest   |
| container_scan_job_runner                         | GitHub action Jobs runtime. For example GitHub default runtimes like ubuntu-latest or you custome runtime. Default = ubuntu-latest                                                                                                       | false    | ubuntu-latest   |
| security_scans_job_runner                         | GitHub action Jobs runtime. For example GitHub default runtimes like ubuntu-latest or you custome runtime. Default = ubuntu-latest                                                                                                       | false    | ubuntu-latest   |
| excluded_jobs                                     | comma separated string of job names to exclude from execution, must match the job names in the workflow                                                                                                                                  | false    |                 |
| allowedLicenses                                   | `allowedLicenses` input is deprecated, and not used anymore. You can set allowed licenses using `ALLOWED_LICENSES` in GitHub action variables in UI.                                                                                     | false    |                 |
| dev_test_branch                                   | Branch names the developer tests and the Pulse reports run for (pull requests into these branches)                                                                                                                                       | false    | `dev`           |
| run_dev_test                                      | Run the `developer_tests` job on pull requests into `dev_test_branch`                                                                                                                                                                    | false    | false           |
| developer_tests_job_runner                        | GitHub action Jobs runtime for the `developer_tests` job                                                                                                                                                                                 | false    | ubuntu-latest   |
| dev_test_install_command                          | Command that installs the project, its test runner and pytest-cov                                                                                                                                                                        | false    | `pip install -r requirements.txt pytest pytest-cov` |
| dev_test_command                                  | Command that runs the tests and writes coverage.py's JSON report to `dev_test_coverage_report_path`                                                                                                                                      | false    | `pytest --cov --cov-branch --cov-report=json:coverage.json` |
| dev_test_coverage_report_path                     | Path of coverage.py's JSON report written by `dev_test_command`                                                                                                                                                                          | false    | `coverage.json` |
| send_dev_test_coverage_report_to_pulse            | Send the test coverage report to Pulse when a pull request is merged into `dev_test_branch`. Needs `run_dev_test`                                                                                                                         | false    | false           |
| pulse_dependencies_working_directory              | Directory the Pulse Version Upgrades report reads Python dependency files from. See [pulse-dependencies-analytics-python](README-pulse-dependencies-analytics-python.md)                                                                 | false    | `.`             |

# Workflow Secrets

| Name | Description | Required | Default |
| ------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------- | ------------ | | - |

# Action variables

> Repository Action Variables to be defined in GitHub UI

| name | description | example | required |
| ---- | ----------- | ------- | -------- |

## How To Suppress Vulnerability Findings

## How To setup:

### CI workflow

In your repo, create a file `ci.yml` under `.github/workflows` folder with below content _(change inputs as required)_.

#### ci.yml

```yaml
name: CI

on:
  pull_request:
    # `closed` is needed for Pulse: its jobs run only when a pull request is merged
    types: [opened, synchronize, reopened, closed]
  issue_comment:

jobs:
  call-workflow:
    uses: studiographene/github-action-workflows/.github/workflows/python-ci.yml@master # if you want alternatively pin to tag version version
    secrets: inherit
    with:
      run_dev_test: true
      send_dev_test_coverage_report_to_pulse: true
```

### Pulse reports

When a pull request is merged, these jobs send [Pulse](https://pulse.studiographene.com) the data for the project's Technical tab:

| Job | Pulse metric | Runs when |
| --- | --- | --- |
| `pulse_security_scans` | Security errors (Semgrep SAST) | Any pull request is merged |
| `pulse_version_upgrades` | Version Upgrades ([pulse-dependencies-analytics-python](README-pulse-dependencies-analytics-python.md)) | A pull request is merged into `dev_test_branch` |
| `developer_tests` | Test Coverage (coverage.py, line coverage) | A pull request is merged into `dev_test_branch`, with `run_dev_test` and `send_dev_test_coverage_report_to_pulse` set |
| `pulse_work_break_down` | Work breakdown | A pull request is merged into `dev_test_branch` |

They run only on a `closed` pull request event, so the calling workflow must list `closed` in its `pull_request` types (as above). Without it, Pulse receives nothing.

The default `dev_test_command` needs `pytest-cov`. For another test runner, set `dev_test_command` to anything that writes coverage.py's JSON report, for example `coverage run -m unittest && coverage json -o coverage.json`.

---

### Jobs list:

#### Jobs have nested steps which are running the mentioned scans.

- Container scan
  - docker build
  - container scan (using [Trivy](https://github.com/aquasecurity/trivy))
- osv
- gitleaks
- license_scan
- lint
- developer_tests
- pulse_security_scans
- pulse_version_upgrades
- pulse_work_break_down
