#!/usr/bin/bash

ssh_harden() {
    local sshd_config="/etc/ssh/sshd_config"

    if [[ ! -f "${sshd_config}" ]]; then
        log ERROR "SSH not configured: ${sshd_config} not found."
        return
    fi

    # apply SSH hardening rules to sshd_config
    set_kv "${sshd_config}" Port "${SSH_PORT}"
    set_kv "${sshd_config}" PasswordAuthentication no
    set_kv "${sshd_config}" PubkeyAuthentication yes
    set_kv "${sshd_config}" PermitRootLogin no
    if [[ -n "${ALLOWED_SSH_USERS}" ]]; then
        set_kv "${sshd_config}" AllowUsers "${ALLOWED_SSH_USERS}"
    fi

    # Make sure the settings really are in the saved file
    if grep -qx "Port ${SSH_PORT}" "${sshd_config}" \
        && grep -qx "PasswordAuthentication no" "${sshd_config}" \
        && grep -qx "PubkeyAuthentication yes" "${sshd_config}" \
        && grep -qx "PermitRootLogin no" "${sshd_config}"; then
        log INFO "SSH configured on port ${SSH_PORT}: key-only login, root login disabled."
    else
        log ERROR "SSH configuration was not saved correctly in ${sshd_config}."
    fi
}
