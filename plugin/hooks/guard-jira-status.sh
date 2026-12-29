#!/usr/bin/env bash
# Stops agents changing Jira status, so that only a person can approve or reject.
# Runs before Jira write tools. Reads the tool call as JSON on stdin.
# Uses only Bash and grep, because Node, Python and jq may not be installed.

input=$(cat)

decide() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

blocked="Software factory rule: agents never change a Jira status. Ask the person to do it in Jira."

if [ -z "$input" ]; then
  decide deny "Software factory: could not read the tool call, so it was blocked."
fi

# The direct status tool, from any Jira connection.
if grep -qE '"tool_name"[[:space:]]*:[[:space:]]*"[^"]*transitionJiraIssue"' <<<"$input"; then
  decide deny "$blocked"
fi

# The same operation, run by name through a general write tool.
if grep -qiE '"name"[[:space:]]*:[[:space:]]*"[^"]*transition[^"]*"' <<<"$input"; then
  decide deny "$blocked"
fi

decide ask "Software factory: general Jira write tools need your confirmation."
