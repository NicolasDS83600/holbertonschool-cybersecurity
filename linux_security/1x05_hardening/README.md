# Linux Capstone: Hardening Automation
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
is the capstone of the Linux Fundamentals module. It validates the
ability to secure a Linux system using automation.
 
Unlike the previous projects, where each task was broken down into
guided steps, here the role is that of an Engineer: a security policy
is provided and the tool to enforce it must be built from the
requirements alone.
 
The project uses a realistic scenario, "The Golden Image". DataFortress
Inc. is deploying 200 new servers over the next quarter and manual
configuration is forbidden. The goal is to develop harden.sh, a
production-grade automation tool that takes a fresh Ubuntu 22.04
server, transforms it into a secured Bastion Host and enforces
compliance with the internal STIG-2024 policy (network, SSH, identity
and system domains). The script must be idempotent, modular and
generate an audit report proving compliance.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Write robust, modular and idempotent Bash scripts.
- Understand the difference between configuration management and
  ad-hoc scripting.
- Understand why hardcoding values in scripts creates security risks.
- Separate logic (libraries) from data (configuration files).
- Safely automate network changes without locking myself out.
- Translate a firewall policy into a persistent configuration file.
- Harden the kernel persistently with sysctl configuration.
- Configure SSH for key-only authentication and disable root login.
- Enforce password policies and account lockout via PAM.
- Clean up unauthorized users and lock the root password.
- Update the system, remove insecure packages and install security
  tools non-interactively.
- Translate a security policy written in plain English into technical
  controls.
- Generate audit reports with log levels to prove compliance.
- Understand the difference between Authentication (AuthN) and
  Authorization (AuthZ).
 
## Practical Tasks
 
Tasks 0 to 2 are practical exercises involving Bash scripts that
together build the harden.sh automation tool.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | Engineering Standards & Architecture | Build a modular architecture with harden.sh, config/harden.cfg, a lib/ directory, timestamped logging and a root check. |
| 1 | The Hardening Policy | Implement the STIG-2024 policy across the network, SSH, identity and system domains, idempotently. |
| 2 | Audit & Verification | Generate audit_report.txt listing all changes, counts, log levels and the compliance status. |
 
## Tools & Technologies
 
- **Linux:** Ubuntu 22.04 as the target operating system.
- **Bash:** Writing modular and idempotent automation scripts.
- **Firewall policy:** Persistent rules in /etc/hardening/firewall.rules.
- **sysctl:** Persistent kernel hardening in /etc/sysctl.conf.
- **SSH / sshd_config:** Key-only authentication, root login disabled.
- **PAM:** Password complexity, expiry and account lockout.
- **apt:** Non-interactive updates and package management.
- **auditd / fail2ban:** Auditing and brute force protection.
- **Logging:** Timestamped logs in /var/log/hardening.log.
 
## Key Takeaways
 
This project helped me understand how organizations actually harden
servers at scale: a security policy written in plain English is
translated into working code that can be applied identically to
hundreds of machines.
 
I gained practical experience designing a modular automation tool,
isolating configuration from logic, enforcing network, SSH, identity
and system controls, and writing scripts that are safe to run
multiple times.
 
It also reinforced the importance of failing safely when not running
as root, logging every action, and producing an audit report so that
compliance can be proven rather than assumed.
 