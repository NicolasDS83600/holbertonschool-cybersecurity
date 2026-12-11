#!/usr/bin/bash

network_harden() {
    local rules_file="/etc/hardening/firewall.rules" sysctl_file="/etc/sysctl.conf"
    local ports=("${SSH_PORT}") port

    # generate firewall policy allowing only SSH and enabled web ports
    if [[ "${ALLOW_HTTP}" == "yes" ]]; then
        ports+=(80)
    fi
    if [[ "${ALLOW_HTTPS}" == "yes" ]]; then
        ports+=(443)
    fi
    mkdir -p "$(dirname "${rules_file}")"
    {
        echo "DEFAULT_INPUT=deny"
        echo "DEFAULT_OUTPUT=allow"
        for port in "${ports[@]}"; do
            echo "ALLOW_TCP=${port}"
        done
    } > "${rules_file}"
    log INFO "Firewall policy created: ports $(join_by_comma "${ports[@]}") ALLOWED."

    # kernel parameters, saved in sysctl.conf so they survive a reboot
    set_kv "${sysctl_file}" "net.ipv4.ip_forward" 0 "="
    set_kv "${sysctl_file}" "net.ipv4.icmp_echo_ignore_all" 1 "="
    log INFO "Kernel hardening saved: IP forwarding disabled, ping ignored."
}
