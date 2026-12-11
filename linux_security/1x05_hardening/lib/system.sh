#!/usr/bin/bash

# function to adds or updates "key<separator>value" in file.
set_kv() {
    local file="$1" key="$2" value="$3" separator="${4:- }"
    if grep -qE "^[[:space:]]*${key}[[:space:]=]" "${file}" 2>/dev/null; then
        sed -i -E "s|^[[:space:]]*${key}[[:space:]=].*|${key}${separator}${value}|" "${file}"
    else
        echo "${key}${separator}${value}" >> "${file}"
    fi
}

# function to concatenates arguments into a comma-separated string.
join_by_comma() {
    local IFS=,
    echo "$*" | sed 's/,/, /g'
}

pkg_installed() {
    local package="$1"
    dpkg-query -W -f='${Status}' "${package}" 2>/dev/null | grep -q '^install ok installed'
}

system_harden() {
    local package pending removed=() installed=()
    export DEBIAN_FRONTEND=noninteractive

    # update and upgrade packages
    if apt-get update -qq >/dev/null 2>&1; then
        pending="$(apt-get -s upgrade | grep -c '^Inst')"
        if [[ "${pending}" -eq 0 ]]; then
            log WARN "Package updates skipped (already up to date)."
        elif apt-get -y -qq -o Dpkg::Options::=--force-confold upgrade >/dev/null 2>&1; then
            log INFO "Packages upgraded: ${pending}."
        else
            log ERROR "Package upgrade failed."
        fi
    else
        log ERROR "apt-get update failed."
    fi

    # Uninstall insecure packages
    for package in ${BLOAT_PACKAGES}; do
        if pkg_installed "${package}"; then
            apt-get -y -qq remove "${package}" >/dev/null 2>&1
        fi
        if pkg_installed "${package}"; then
            log ERROR "Could not remove ${package}."
        else
            removed+=("${package}")
        fi
    done
    if [[ ${#removed[@]} -gt 0 ]]; then
        log INFO "Removed: $(join_by_comma "${removed[@]}")."
    fi

    # Install security tools
    for package in ${TOOL_PACKAGES}; do
        if ! pkg_installed "${package}"; then
            apt-get -y -qq install "${package}" >/dev/null 2>&1
        fi
        if pkg_installed "${package}"; then
            installed+=("${package}")
        else
            log ERROR "Could not install ${package}."
        fi
    done
    if [[ ${#installed[@]} -gt 0 ]]; then
        log INFO "Installed: $(join_by_comma "${installed[@]}")."
    fi
}

# Audit report, written in the current directory
generate_report() {
    local status="PASS" border="==============================================" report_line
    if [[ "${error_count}" -gt 0 ]]; then
        status="FAIL"
    fi
    {
        echo "${border}"
        echo " HARDENING AUDIT REPORT - $(date '+%Y-%m-%d %H:%M:%S')"
        echo "${border}"
        echo
        if [[ "${status}" == "PASS" ]]; then
            echo "[INFO] Hardening procedure completed successfully."
        fi
        for report_line in "${report_lines[@]}"; do
            echo "${report_line}"
        done
        echo
        echo "${border}"
        echo " COMPLIANCE STATUS: ${status}"
        echo "${border}"
    } > audit_report.txt
    log INFO "Audit report written to audit_report.txt"
}
