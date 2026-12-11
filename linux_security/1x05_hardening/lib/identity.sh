#!/usr/bin/bash

identity_harden() {
    local pam_password_file="/etc/pam.d/common-password"
    local pam_auth_file="/etc/pam.d/common-auth"
    local pam_account_file="/etc/pam.d/common-account"
    local pam_line user_name user_id removed=()

    # Enforce password complexity (length, character types) and expiration policy
    pam_line="password requisite pam_pwquality.so retry=3 minlen=${PASS_MIN_LEN} ucredit=-1 lcredit=-1 dcredit=-1 ocredit=-1"
    if grep -q '^password.*pam_pwquality.so' "${pam_password_file}"; then
        sed -i "s|^password.*pam_pwquality.so.*|${pam_line}|" "${pam_password_file}"
    else
        sed -i "/^password.*pam_unix.so/i ${pam_line}" "${pam_password_file}"
    fi
    set_kv /etc/login.defs PASS_MAX_DAYS "${PASS_MAX_DAYS}"
    log INFO "Password policy set: ${PASS_MIN_LEN} characters minimum, upper+lower+digit+special, max age ${PASS_MAX_DAYS} days."

    # Lock user accounts after too many failed login attempts via pam_faillock
    set_kv /etc/security/faillock.conf deny "${FAIL_LOCK_ATTEMPTS}" "="
    if ! grep -q 'pam_faillock.so' "${pam_auth_file}"; then
        sed -i '/^auth.*pam_unix.so/i auth required pam_faillock.so preauth' "${pam_auth_file}"
        sed -i '/^auth.*pam_unix.so/a auth [default=die] pam_faillock.so authfail\nauth sufficient pam_faillock.so authsucc' "${pam_auth_file}"
        echo "account required pam_faillock.so" >> "${pam_account_file}"
    fi
    log INFO "Account lockout set: ${FAIL_LOCK_ATTEMPTS} failed attempts."

    # Remove non-admin human accounts (UID 1001–65533, excluding 'nobody')
    # (UID 65534 is 'nobody', a system account that must stay)
    while IFS=: read -r user_name _ user_id _; do
        if [[ "${user_id}" -gt 1000 && "${user_id}" -lt 65534 ]] && ! id -nG "${user_name}" | grep -qwE "${ADMIN_GROUPS// /|}"; then
            if userdel -r "${user_name}" >/dev/null 2>&1; then
                removed+=("${user_name}")
            else
                log ERROR "Could not delete user ${user_name}."
            fi
        fi
    done < <(getent passwd)
    if [[ ${#removed[@]} -gt 0 ]]; then
        log INFO "${#removed[@]} unauthorized users removed: $(join_by_comma "${removed[@]}")."
    else
        log INFO "0 unauthorized users removed."
    fi

    # Disable direct root login by locking the root password
    if passwd -l root >/dev/null 2>&1; then
        log INFO "Root password locked."
    else
        log ERROR "Could not lock the root password."
    fi
}
