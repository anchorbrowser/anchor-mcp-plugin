#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

claude plugin validate .claude-plugin/marketplace.json --strict
claude plugin validate anchor-web-tasks --strict --profile directory --json | jq -e '
  .success and (.directory.incomplete == false) and
  (.provides.skills == ["anchor-web-tasks:research"]) and
  (.provides.mcpServers == [{
    name: "anchor-research", type: "http", target: "https://api.anchorbrowser.io/v1/mcp/research"
  }]) and
  (.provides | del(.skills, .mcpServers) | all(.[]; length == 0)) and
  (.runs | all(.[]; length == 0)) and
  ([.hosts.named[].host] == ["api.anchorbrowser.io"])
' >/dev/null || { echo "Expected only the research skill and hosted research server." >&2; exit 1; }

jq -e --slurpfile manifest anchor-web-tasks/.claude-plugin/plugin.json '
  [.plugins[] | select(.name == "anchor-web-tasks")] == [
    ($manifest[0] | {name, displayName, description}) + {source: "./anchor-web-tasks"}
  ]
' .claude-plugin/marketplace.json >/dev/null || { echo "Research listing disagrees with the plugin manifest." >&2; exit 1; }
