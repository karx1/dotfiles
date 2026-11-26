#!/usr/bin/env bash
set -euo pipefail

COMMAND=$(jq -r '.tool_input.command // empty')

if [[ -z "$COMMAND" ]]; then
  exit 0
fi

# Match common inline file-editing and redirection patterns
if echo "$COMMAND" | grep -qE '(^|[;&|]\s*)(sed\s+-i|perl\s+-i|awk\s+-i|tee\s+|python3?\s+-c.*(open\(|write_text|write_bytes)|cat\s*<<.*>|echo\s+.*>)'; then
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: "Do not modify files using Bash commands (sed, python, tee, or redirection). Use the built-in Edit or Write tools so changes appear in the diff viewer."
    }
  }'
  exit 0
fi

exit 0

