#!/bin/sh
# Prints rules/engineering.md as session context, with the plugin's own location filled in.
# The output is one JSON object carrying the text in the field Claude Code reads and in the one Copilot CLI reads.
set -eu

PLUGIN_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
export PLUGIN_ROOT

# The path is spliced in with index/substr, not as a pattern replacement, so no character in it is special.
text=$(awk '
  BEGIN { root = ENVIRON["PLUGIN_ROOT"]; mark = "{{PLUGIN_ROOT}}" }
  {
    line = ""
    while ((i = index($0, mark)) > 0) {
      line = line substr($0, 1, i - 1) root
      $0 = substr($0, i + length(mark))
    }
    line = line $0
    gsub(/\\/, "&&", line)
    gsub(/"/, "\\\"", line)
    gsub(/\t/, "\\t", line)
    gsub(/\r/, "", line)
    printf "%s\\n", line
  }' "$PLUGIN_ROOT/rules/engineering.md")

printf '{"additionalContext":"%s","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$text" "$text"
