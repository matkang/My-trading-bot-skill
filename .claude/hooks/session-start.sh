#!/bin/bash
# Cloud-session installer for RTK (Apache-2.0 edition) and Serena.
# Runs only when Claude Code sets CLAUDE_CODE_REMOTE=true.
# Every step is best-effort. This script always exits 0 and prints nothing
# on stdout, so a failure cannot block the session or land in Claude's context.

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Bound the whole install. The settings hook timeout is slightly higher.
# A killed install is retried on the next session; the outer exit is always 0.
if [ -z "${SESSION_START_BOUNDED:-}" ]; then
  export SESSION_START_BOUNDED=1
  if command -v timeout >/dev/null 2>&1; then
    timeout 210s bash "$0" "$@"
  else
    bash "$0" "$@"
  fi
  exit 0
fi

export PATH="${HOME}/.local/bin:${PATH:-/usr/bin:/bin}"

LOG_DIR="${XDG_CACHE_HOME:-${HOME}/.cache}/trading-bot-skill"
if ! mkdir -p "${LOG_DIR}" 2>/dev/null; then
  LOG_DIR="/tmp"
fi
LOG_FILE="${LOG_DIR}/session-start.log"

log() {
  printf '%s %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$*" >>"${LOG_FILE}" 2>/dev/null || true
}

run_bounded() {
  # usage: run_bounded SECONDS "label" command...
  local seconds="$1"
  local label="$2"
  shift 2
  log "start ${label}"
  if command -v timeout >/dev/null 2>&1; then
    if timeout "${seconds}s" "$@" >>"${LOG_FILE}" 2>&1; then
      log "ok ${label}"
      return 0
    fi
  else
    if "$@" >>"${LOG_FILE}" 2>&1; then
      log "ok ${label}"
      return 0
    fi
  fi
  log "failed ${label}"
  return 0
}

install_rtk() {
  if command -v rtk >/dev/null 2>&1; then
    log "rtk present: $(command -v rtk)"
    return 0
  fi
  # OSS edition is the Apache-2.0 binary. The default edition also links a
  # BUSL-1.1 engine, which this repo does not install.
  run_bounded 60 "rtk-install" \
    env RTK_EDITION=oss sh -c 'curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh'
}

install_uv() {
  if command -v uv >/dev/null 2>&1; then
    log "uv present: $(command -v uv)"
    return 0
  fi
  run_bounded 60 "uv-install" \
    sh -c 'curl -LsSf https://astral.sh/uv/install.sh | sh'
  export PATH="${HOME}/.local/bin:${PATH:-/usr/bin:/bin}"
}

install_serena() {
  if command -v serena >/dev/null 2>&1; then
    log "serena present: $(command -v serena)"
    return 0
  fi
  if ! command -v uv >/dev/null 2>&1; then
    log "uv missing, skip serena"
    return 0
  fi
  run_bounded 120 "serena-install" uv tool install -p 3.13 serena-agent
}

quiet_dashboard() {
  # First launch otherwise tries to open a browser when a display exists.
  # Leave an explicit true/false choice alone.
  if ! command -v serena >/dev/null 2>&1; then
    return 0
  fi
  if [ ! -f "${HOME}/.serena/serena_config.yml" ]; then
    run_bounded 30 "serena-init" serena init
  fi
  local py
  py="$(sed -n '1s/^#!//p' "$(command -v serena)")"
  if [ ! -x "${py}" ]; then
    log "serena interpreter missing, skip dashboard setting"
    return 0
  fi
  run_bounded 20 "serena-dashboard" "${py}" -c '
from serena.config.serena_config import SerenaConfig
cfg = SerenaConfig.from_config_file()
if cfg.web_dashboard_open_on_launch is None:
    cfg.save_web_dashboard_open_on_launch(False)
'
}

install_rtk || true
install_uv || true
install_serena || true
quiet_dashboard || true
log "session-start finished"
exit 0
