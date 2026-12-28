#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if grep -Eiw 'install|npm|pnpm|npx|curl|wget' anchor-web-tasks/README.md; then
  echo "Keep setup commands outside the directory package." >&2
  exit 1
fi

claude plugin validate .claude-plugin/marketplace.json --strict
claude plugin validate anchor-web-tasks --strict --profile directory --json | jq -e '
  .success and
  (.provides.skills | sort == ["anchor-web-tasks:compare", "anchor-web-tasks:diagnose"]) and
  (.provides | del(.skills) | all(.[]; length == 0)) and
  (.runs | all(.[]; length == 0)) and
  (.hosts.named | length == 0)
' >/dev/null || { echo "Expected two skills and no servers, hooks, hosts or executable components." >&2; exit 1; }

jq -e --slurpfile manifest anchor-web-tasks/.claude-plugin/plugin.json '
  [.plugins[] | select(.name == $manifest[0].name)] == [
    ($manifest[0] | {name, displayName, description}) + {source: "./anchor-web-tasks"}
  ]
' .claude-plugin/marketplace.json >/dev/null || { echo "Run diagnostics listing disagrees with the plugin manifest." >&2; exit 1; }
