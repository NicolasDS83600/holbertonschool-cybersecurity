#!/bin/bash

set -euo pipefail

#check if the config file exists and is readable
if [[ ! -f "sentinel.conf" ]] || [[ ! -r "sentinel.conf" ]]; then
    echo "error: sentinel.conf not found or not readable" >&2
    exit 1
fi

# shellcheck source=sentinel.conf
source "sentinel.conf"

#validate that required config variables are defined and non-empty
if [[ -z "${SERVICES+x}" ]] || [[ ${#SERVICES[@]} -eq 0 ]]; then
    echo "error: SERVICES is not defined or is empty in sentinel.conf" >&2
    exit 1
fi

if [[ -z "${FILES_TO_WATCH+x}" ]] || [[ ${#FILES_TO_WATCH[@]} -eq 0 ]]; then
    echo "error: FILES_TO_WATCH is not defined or is empty in sentinel.conf" >&2
    exit 1
fi

check_services() {
    for svc in "${SERVICES[@]}"; do
        if pgrep -f "$svc" >/dev/null 2>&1; then
            echo "OK: $svc is running"

        else
            if eval "$svc"; then
                echo "FIXED: Restarted $svc"
            else
                echo "ERROR: Failed to restart $svc"
            fi
        fi
    done
}

echo "configuration loaded successfully."
echo "monitoring services: ${SERVICES[*]}"
echo "watching files: ${FILES_TO_WATCH[*]}"

check_services
