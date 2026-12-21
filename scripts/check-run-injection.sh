#!/usr/bin/env bash
set -euo pipefail

if (( $# > 1 )) || { (( $# == 1 )) && [[ $1 != --self-test ]]; }; then
  echo "Usage: $0 [--self-test]" >&2
  exit 2
fi
cd "$(dirname "$0")/.."
command -v ruby >/dev/null || { echo "Ruby with YAML support is required" >&2; exit 3; }

# Parse the YAML tree as data, keeping source locations for diagnostics.
exec ruby -ryaml - "$@" <<'RUBY'
# Dockerfile paths can come from find. Other matrices and workflow inputs
# here come from caller configuration, fixed values or numeric shard IDs.
UNTRUSTED = /\b(?:
  github\.(?:head_ref|base_ref|ref_name|event\.(?:
    pull_request\.(?:title|body|head\.(?:ref|label))|
    comment\.body|issue\.(?:title|body)|head_commit\.message|commits|pages
  ))|matrix\.dockerfile_paths
)\b/ix

def mapping(node)
  raise TypeError unless node.mapping?
  node.children.each_slice(2).to_h { |key, value| [key.value, value] }
end

def check_script(node, lines)
  raise TypeError unless node.scalar?
  # YAML folds some newlines into spaces. Match the decoded value, but
  # locate each expression in the original source for the line number.
  locations = (node.start_line..node.end_line).flat_map do |i|
    line = lines[i].to_s
    line = line[0...node.end_column] if i == node.end_line
    line = line[node.start_column..-1] if i == node.start_line
    [i + 1] * line.to_s.scan(/\$\{\{/).size
  end
  hits = []
  node.value.scan(/\$\{\{((?:'[^']*'|[^'}]|}(?!}))*?)}}/m).each_with_index do |(expr), i|
    # Normalise index syntax and ignore string literals in expressions.
    path = expr.gsub(/\[\s*'([\w-]+)'\s*\]/, '.\1').gsub(/'[^']*'/, "''").gsub(/\s*\.\s*/, ".")
    hits << (locations[i] || node.start_line + 1) if path.match?(UNTRUSTED)
  end
  hits
end

def violations(source)
  lines = source.lines
  jobs = mapping(YAML.parse(source).root).fetch("jobs")
  hits = []
  mapping(jobs).each_value do |job|
    steps = mapping(job)["steps"]
    next unless steps
    raise TypeError unless steps.sequence?
    steps.children.each do |step|
      fields = mapping(step)
      hits.concat(check_script(fields["run"], lines)) if fields["run"]
      if fields["uses"]&.value =~ %r{\Aactions/github-script@}i
        script = mapping(fields.fetch("with")).fetch("script")
        hits.concat(check_script(script, lines))
      end
    end
  end
  hits.uniq
end

if ARGV.first == "--self-test"
  hit = <<~'YAML'
    jobs:
      test:
        steps:
          - uses: actions/github-script@v7
            with:
              script: |
                const value = 1
                console.log("${{ github.event.issue.body }}")
  YAML
  clean = <<~'YAML'
    jobs:
      test:
        steps:
          - env:
              TITLE: ${{ github.event.pull_request.title }}
            run: |
              echo "$TITLE"
  YAML
  abort "Guard self-test failed" unless violations(hit) == [8] && violations(clean).empty?
  puts "Guard self-test passed"
  exit
end

begin
  paths = Dir[".github/workflows/*.{yml,yaml}"].sort
  abort "No workflows found" if paths.empty?
  source = nil
  errors = []
  paths.each do |path|
    source = path
    violations(File.read(path)).each { |line| errors << "#{path}:#{line}" }
  end
rescue SystemCallError, Psych::Exception, KeyError, TypeError, NoMethodError => e
  warn "Cannot read workflow (#{e.class}) at #{source}"
  exit 3
end
unless errors.empty?
  warn errors.join("\n")
  exit 1
end
RUBY
