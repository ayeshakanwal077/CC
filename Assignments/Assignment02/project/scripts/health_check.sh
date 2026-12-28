#!/usr/bin/env bash
set -u

LOG_FILE="${LOG_FILE:-/var/log/nginx/backend_health.log}"
BACKENDS=("10.0.10.249" "10.0.10.154" "10.0.10.179")
INTERVAL=30

while true; do
  ts="$(date -u '+%Y-%m-%d %H:%M:%S UTC')"
  for ip in "${BACKENDS[@]}"; do
    code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 3 "http://${ip}/")"
    if [ "$code" = "200" ]; then
      echo "$ts [OK] backend=$ip status=$code" | tee -a "$LOG_FILE"
    else
      echo "$ts [ALERT] backend=$ip status=${code:-000} (unreachable/down)" | tee -a "$LOG_FILE"
    fi
  done
  sleep "$INTERVAL"
done
