#!/usr/bin/env bash
set -euo pipefail

cmd="${1:-status}"
shift || true

case "$cmd" in
  status)
    command -v gws >/dev/null 2>&1 && gws --version || { echo "gws not installed"; exit 1; }
    gws auth list || true
    ;;
  install)
    npm install -g @googleworkspace/cli
    ;;
  auth-setup)
    gws auth setup
    ;;
  auth-login)
    scopes="${1:-drive,gmail,calendar}"
    gws auth login --scopes "$scopes"
    ;;
  drive-recent)
    n="${1:-10}"
    gws drive files list --params "{\"pageSize\": ${n}}"
    ;;
  gmail-unread)
    n="${1:-20}"
    gws gmail users messages list --params "{\"userId\":\"me\",\"q\":\"is:unread\",\"maxResults\": ${n}}"
    ;;
  calendar-next)
    n="${1:-10}"
    gws calendar events list --params "{\"calendarId\":\"primary\",\"singleEvents\":true,\"orderBy\":\"startTime\",\"maxResults\": ${n}}"
    ;;
  *)
    echo "Unknown command: $cmd"
    echo "Usage: $0 {status|install|auth-setup|auth-login|drive-recent|gmail-unread|calendar-next}"
    exit 2
    ;;
esac
