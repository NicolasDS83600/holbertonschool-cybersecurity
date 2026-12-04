# Identity & Access Management
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
focuses on the full identity lifecycle on a Linux system: detecting
malicious accounts, securing authentication and implementing access
controls that actually work.
 
The goal is to audit existing accounts to find backdoors and dormant
threats, harden authentication mechanisms against brute force and
credential theft, and enforce least privilege to limit the blast
radius when a compromise occurs.
 
The project uses a realistic scenario, "The Identity Purge". ACME
Corp's IT Director reports concerning findings on srv-legacy-01:
ghost UID 0 accounts, service accounts with login shells, weak MD5
password hashes, SSH root login enabled and no password policy.
Instead of only fixing the machine, the tasks involve writing
reusable Bash audit and hardening scripts that detect these issues on
any system.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Read the structure of /etc/passwd and understand why UID 0 is
  special.
- Read the structure of /etc/shadow and recognize password hash
  formats ($1$, $5$, $6$).
- Tell service accounts from human accounts and understand why UIDs
  below 1000 should never have login shells.
- Detect unauthorized accounts with root-level privileges.
- Identify users in dangerous groups such as sudo, docker, disk and
  shadow.
- Harden the SSH configuration by disabling root login and password
  authentication.
- Validate a configuration before reloading a service (sshd -t,
  visudo -c).
- Enforce password complexity and length with PAM and pwquality.
- Onboard users securely with a locked password and SSH key-based
  access only.
- Grant granular sudo permissions following the principle of least
  privilege.
- Understand the risks of NOPASSWD and of allowing editors such as vim
  through sudo.
  
## Practical Tasks
 
Tasks 0 to 7 are practical exercises involving Linux commands and Bash
scripts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | The Ghost User Hunter | Detect accounts other than root that have UID 0 in /etc/passwd. |
| 1 | The Service Shells | Identify service accounts (UID < 1000) that have an interactive shell. |
| 2 | The Dangerous Groups | Find standard users who belong to the disk, docker or shadow groups. |
| 3 | SSH Configuration | Harden sshd_config and validate it with sshd -t before reloading. |
| 4 | Password Policy | Enforce password length and complexity through PAM and pwquality. |
| 5 | Shadow Crypto Audit | Detect accounts that still use obsolete MD5 password hashes. |
| 6 | The Secure Onboarding | Create users with a locked password and an SSH public key only. |
| 7 | Least Privilege Sudo | Configure granular sudo permissions and validate them with visudo -c. |
 
## Theoretical Review
 
The tasks 8 to 13 consist of theoretical questions to test
understanding of identity and access management concepts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 8 | Review: Authentication vs Authorization | Understand the difference between proving identity and being allowed to act. |
| 9 | Review: Sudo: su vs -i | Understand why sudo -i is preferred over sudo su. |
| 10 | Review: The "NOPASSWD" Risk | Understand why NOPASSWD: ALL is a critical security failure. |
| 11 | Review: Hash Types | Understand what $6$ means and why /etc/shadow must be protected. |
| 12 | Review: The Sudo Risk | Understand how allowing vim through sudo leads to a root shell. |
| 13 | Review: The Locked Account | Understand the difference between password and public key login on locked accounts. |
 
## Tools & Technologies
 
- **Linux:** Operating system and command-line environment.
- **Bash:** Writing audit and hardening scripts.
- **/etc/passwd / /etc/shadow:** Account and password hash databases.
- **awk / grep / cut:** Parsing and filtering account files.
- **useradd / passwd:** Creating and locking user accounts.
- **SSH / sshd_config:** Securing remote access, key-based authentication.
- **sshd -t:** Validating the SSH configuration before reloading.
- **PAM / pwquality:** Enforcing password complexity policies.
- **sudo / sudoers / visudo:** Managing and validating privileged access.
- **chmod / chown:** Setting permissions and ownership on SSH files.

## Key Takeaways
 
This project helped me understand that identity is the new perimeter:
attackers bypass firewalls by stealing credentials, so every account,
password hash and privilege on a system matters.
 
I gained practical experience writing Bash scripts that audit
accounts, groups and password hashes, harden SSH and PAM
configurations, onboard users without ever creating a password, and
grant sudo access following the principle of least privilege.
 
It also reinforced the importance of validating configurations before
applying them, giving users only the access they need, and building
reusable detection tools instead of fixing a single machine by hand.