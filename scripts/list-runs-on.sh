#!/usr/bin/env bash
set -euo pipefail

if (( $# > 1 )) || { (( $# == 1 )) && [[ $1 != --check ]]; }; then
  echo "Usage: $0 [--check]" >&2
  exit 2
fi
cd "$(dirname "$0")/.."
command -v ruby >/dev/null || { echo "Ruby with YAML support is required" >&2; exit 3; }

# Parse data only. A step's script or a comment can also contain "runs-on:".
exec ruby -ryaml - "$@" <<'RUBY'
check = ARGV.first == "--check"
fallback = "vars.CI_LINUX_RUNNER || 'ubuntu-latest'"
inventory = []
errors = []
begin
  pins = check ? File.readlines("docs/runs-on-pinned.txt", chomp: true) : []
  paths = Dir[".github/workflows/*.{yml,yaml}"].sort
  abort "No workflows found" if paths.empty?
  source = "docs/"
  paths.each do |path|
    source = path
    file = File.basename(path)
    workflow = YAML.safe_load(File.read(path))
    # Ruby's YAML 1.1 parser also reads unquoted 'on' as true.
    triggers = workflow["on"] || workflow[true]
    call = triggers.is_a?(Hash) && triggers["workflow_call"]
    inputs = call.is_a?(Hash) ? call.fetch("inputs", {}) : {}
    runners = inputs.keys.grep(/(?:\A|_)job_runner\z/)
    runners.each do |key|
      errors << "#{file}:#{key} must default to an empty string" unless inputs[key]["default"] == ""
    end

    workflow.fetch("jobs").each do |job, config|
      next if config.key?("uses") && !config.key?("runs-on")
      label = config.fetch("runs-on")
      row = "#{file}:#{job}:#{label}"
      inventory << row
      next unless check
      next if pins.delete(row)
      next if label == "${{ #{fallback} }}"
      next if runners.any? { |key| label == "${{ inputs.#{key} || #{fallback} }}" }
      errors << "#{file}:#{job} needs a runner switch or an exact pin"
    end
  end
  unless check
    puts inventory
    exit
  end
  errors << "Remove stale entries in docs/runs-on-pinned.txt" unless pins.empty?
  source = "docs/runs-on.txt"
  unless File.readlines("docs/runs-on.txt", chomp: true) == inventory
    errors << "Refresh the inventory with scripts/list-runs-on.sh > docs/runs-on.txt"
  end
rescue SystemCallError, Psych::Exception, KeyError, TypeError, NoMethodError => e
  warn "Cannot read workflow inventory (#{e.class}) at #{source || 'docs/'}"
  exit 3
end
unless errors.empty?
  warn errors.join("\n")
  exit 1
end
RUBY
