#!/usr/bin/env bash

set -u

BACKENDS=(
    "10.0.10.38"
    "10.0.10.49"
    "10.0.10.151"
)

LOG_FILE="$HOME/backend-health.log"

while true; do
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    for backend in "${BACKENDS[@]}"; do
        if curl -fsS --max-time 3 "http://${backend}/" >/dev/null; then
            echo "[$timestamp] HEALTHY backend=$backend" | tee -a "$LOG_FILE"
        else
            echo "[$timestamp] ALERT backend=$backend status=UNHEALTHY" | tee -a "$LOG_FILE"
        fi
    done

    sleep 30
done
