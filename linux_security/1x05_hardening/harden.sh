#!/usr/bin/bash

set -u
 
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
 
# Fail-safe: only root can harden a server
if [[ "${EUID}" -ne 0 ]]; then
    echo "[ERROR] harden.sh must be run as root." >&2
    exit 1
fi
 
source "${script_dir}/config/harden.cfg"
source "${script_dir}/lib/system.sh"
source "${script_dir}/lib/network.sh"
source "${script_dir}/lib/ssh.sh"
source "${script_dir}/lib/identity.sh"

error_count=0
report_lines=()

# Writes to the log file and the screen, and keeps the line for the audit report.
log() {
    local level="$1" message="$2"
    echo "$(date '+%Y-%m-%d %H:%M:%S') [${level}] ${message}" | tee -a "${LOG_FILE}"
    if [[ "${level}" == "ERROR" ]]; then
        error_count=$((error_count + 1))
    fi
    report_lines+=("[${level}] ${message}")
}

log INFO "Hardening framework initialized"
report_lines=()

system_harden
network_harden
ssh_harden
identity_harden
generate_report
 