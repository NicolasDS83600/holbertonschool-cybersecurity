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

log() {
    printf "{\"timestamp\": \"%s\", \"component\": \"%s\", \"target\": \"%s\", \"status\": \"%s\", \"details\": \"%s\"}\n" \
        "$(date -u +%FT%TZ)" "$1" "$2" "$3" "$4" >> "/var/log/sentinel.log"
}

check_services() {
    for svc in "${SERVICES[@]}"; do
        if pgrep -f "$svc" >/dev/null 2>&1; then
            echo "OK: $svc is running"
            log "SERVICE" "$svc" "OK" "$svc is running"
        else
            if eval "$svc"; then
                echo "FIXED: Restarted $svc"
                log "SERVICE" "$svc" "FIXED" "Restarted $svc"
            else
                echo "ERROR: Failed to restart $svc"
                log "SERVICE" "$svc" "ALERT" "Failed to restart $svc"
            fi
        fi
    done
}

backups_dir="/var/backups/sentinel"

check_integrity(){
    for file in "${FILES_TO_WATCH[@]}"; do
        if cmp -s <(md5sum < "$file" 2>/dev/null) <(md5sum < "$backups_dir/${file##*/}.gold"); then
            echo "OK: $file integrity verified"
            log "INTEGRITY" "$file" "OK" "$file integrity verified"
        else
            cp -p "$backups_dir/${file##*/}.gold" "$file"
            echo "FIXED: Restored $file"
            log "INTEGRITY" "$file" "FIXED" "Restored $file"
        fi
    done
}

check_ports(){
    for port in $(ss -lntp | awk 'NR > 1 {print $4}' | awk -F ':' '{print $NF}'); do

        # Check if the port is allowed
        allowed=false

        for allowed_port in "${ALLOWED_PORTS[@]}"; do
            if [[ "$port" == "$allowed_port" ]]; then
                allowed=true
                break
            fi
        done

        # Handle unauthorized ports and attempt to close TCP connections
        if [[ "$allowed" == false ]]; then
            if ss -K sport = ":$port" 2>/dev/null; then
                echo "ALERT: Killed rogue process on port $port"
                log "PORT" "$port" "ALERT" "Killed rogue process on port $port"
            else
                echo "ERROR: Failed to close socket on port $port" >&2
                log "PORT" "$port" "ALERT" "Failed to close socket on port $port"
            fi
        fi
    done
}

echo "configuration loaded successfully."
echo "monitoring services: ${SERVICES[*]}"
echo "watching files: ${FILES_TO_WATCH[*]}"

check_services
check_integrity
check_ports
