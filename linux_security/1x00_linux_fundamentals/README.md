# Linux Fundamentals & Security Baseline

## Project Description

This project, part of the Holberton School Cybersecurity curriculum,
focuses on the fundamentals of Linux system administration and security.

The goal is to investigate and address security issues on a Linux server
caused by incorrect file permissions, insecure configurations, and poor
access management.

The project uses a realistic scenario in which a previous administrator
left a server with several security problems. Instead of making changes
manually on the remote machine, the tasks involve writing Bash scripts
locally, transferring them with SCP, and executing them through SSH.

## Learning Objectives

By completing this project, I learned how to:
- Transfer files and execute commands on a remote server using SSH and
  SCP.
- Search for files using find and multiple search criteria.
- Search file contents using grep.
- Process command output with pipes, sort, and uniq.
- Find files with the SUID permission bit.
- Manage file attributes using chattr.
- Configure shared directories with group ownership, SGID, and the
  Sticky Bit.
- Configure restricted command access with sudo.
- Set directory permissions and configure log rotation.
- Understand Linux permissions and common security risks.

## Practical Tasks

Tasks 0 to 8 are practical exercises involving Linux commands and Bash
scripts.

| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | Who Dis? | Create and execute a script remotely using SCP and SSH. |
| 1 | The Needle in the Haystack | Find files using multiple criteria with find. |
| 2 | Content Mining | Search for sensitive information inside files using grep. |
| 3 | The Piping Logic | Process command output to identify file ownership statistics. |
| 4 | The SUID Audit | Find files with the SUID bit enabled. |
| 5 | The Immortal File | Remove immutable attributes using chattr and delete protected files. |
| 6 | The Collaboration Folder | Configure a shared directory using group ownership, SGID and Sticky Bit. |
| 7 | The Audit Gateway | Configure restricted file access using a sudo wrapper. |
| 8 | The Log Creation Policy | Configure directory permissions and log rotation policies. |

## Theoretical Review

The tasks 9 to 15 consist of theoretical questions to test understanding of Linux permissions and security concepts.

| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 9 | The 777 Trap | Understand why giving everyone full permissions is a security risk. |
| 10 | The Directory Execute Bit | Understand how execute permissions affect directory access. |
| 11 | The Dangerous SUID | Understand the security risks of setting SUID on text editors. |
| 12 | Group Precedence | Understand how Linux evaluates file permissions for owners, groups and others. |
| 13 | Sticky Bit Utility | Understand how the Sticky Bit protects files in shared directories. |
| 14 | The Unkillable Process | Learn how to identify processes holding deleted files open using lsof or /proc. |
| 15 | The Octal Trap | Understand octal permissions, SUID and why SUID is ignored on interpreted scripts. |

## Tools & Technologies

- **Linux:** Operating system and command-line environment.
- **Bash:** Writing scripts and automating tasks.
- **SSH:** Secure remote server connections.
- **SCP:** Secure file transfers.
- **chmod:** Managing file permissions.
- **chown / chgrp:** Managing ownership.
- **find / grep:** Searching and analyzing files.
- **chattr:** Managing file attributes.
- **ACLs / sudo:** Understanding and managing access control.
- **logrotate:** Managing log rotation.

## Key Takeaways

This project helped me understand how Linux permissions and access
controls affect system security.

I gained practical experience writing Bash scripts, searching and
inspecting files, configuring shared directories, managing special
permissions, and working with remote servers.

It also reinforced the importance of limiting access, checking
configurations carefully, and automating administration tasks instead of
making uncontrolled changes directly on a production server.