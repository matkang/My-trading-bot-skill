#!/bin/bash
# Claude Code PreToolUse guard for RTK.
# If rtk is missing, times out, or prints anything other than a JSON object,
# exit 0 with no stdout so Claude runs the original command unchanged.

export PATH="${HOME}/.local/bin:${PATH:-/usr/bin:/bin}"

if ! command -v rtk >/dev/null 2>&1; then
  exit 0
fi

input="$(cat || true)"
if [ -z "${input}" ]; then
  exit 0
fi

log_dir="${XDG_CACHE_HOME:-${HOME}/.cache}/trading-bot-skill"
err="/dev/null"
if mkdir -p "${log_dir}" 2>/dev/null; then
  err="${log_dir}/rtk-hook.log"
fi

status=0
if command -v timeout >/dev/null 2>&1; then
  out="$(printf '%s' "${input}" | timeout 3s rtk hook claude 2>>"${err}")" || status=$?
else
  out="$(printf '%s' "${input}" | rtk hook claude 2>>"${err}")" || status=$?
fi

if [ "${status}" -ne 0 ] || [ -z "${out}" ]; then
  exit 0
fi

# Rewrite a leading "rtk" to its absolute path so the Bash tool still works
# when ~/.local/bin is not on that process's PATH. Anything unexpected is dropped.
rewritten="$(printf '%s' "${out}" | python3 -c '
import json, shlex, shutil, sys
try:
    obj = json.load(sys.stdin)
except Exception:
    sys.exit(1)
if not isinstance(obj, dict):
    sys.exit(1)
hook_out = obj.get("hookSpecificOutput")
if isinstance(hook_out, dict):
    updated = hook_out.get("updatedInput")
    if isinstance(updated, dict) and isinstance(updated.get("command"), str):
        command = updated["command"]
        if command == "rtk" or command.startswith("rtk "):
            path = shutil.which("rtk")
            if not path:
                sys.exit(1)
            updated["command"] = shlex.quote(path) + command[len("rtk"):]
json.dump(obj, sys.stdout, separators=(",", ":"))
sys.stdout.write("\n")
')" || exit 0

printf '%s\n' "${rewritten}"
exit 0
