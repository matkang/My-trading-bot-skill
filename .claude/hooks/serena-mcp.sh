#!/bin/bash
# Launch the official Serena MCP command.
# A missing binary waits briefly for the SessionStart installer, then exits 1.
# Claude Code treats a failed stdio MCP server as non-fatal.

export PATH="${HOME}/.local/bin:${PATH:-/usr/bin:/bin}"
export SERENA_USAGE_REPORTING=false

deadline=$((SECONDS + 40))
while ! command -v serena >/dev/null 2>&1; do
  if [ "${SECONDS}" -ge "${deadline}" ]; then
    echo "serena is not installed; continuing without it" >&2
    exit 1
  fi
  sleep 1
done

exec serena start-mcp-server --context=claude-code --project-from-cwd --open-web-dashboard false
