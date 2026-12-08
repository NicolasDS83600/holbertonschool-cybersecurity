# Security Automation
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
focuses on automating security enforcement on a Linux system with a
self-healing agent.
 
The goal is to move from fixing problems manually to building an
automated agent that keeps a system in its desired state. This is the
foundation of Infrastructure as Code and Configuration Management
tools such as Ansible or Puppet, and of security tools such as OSSEC,
Wazuh and EDR solutions.
 
The project uses a realistic scenario, "The Unstable Server". ACME
Corp's production server srv-prod-01 is critical but unstable: the web
server crashes randomly, someone keeps modifying /etc/ssh/sshd_config
to re-enable root login, and unknown processes appear on strange
ports. The tasks involve building Sentinel, a Bash agent (sentinel.sh)
that monitors critical services and files, repairs them automatically
when they are broken or modified, reports its activity in structured
JSON format and persists across reboots using systemd.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Design modular scripts with functions and separate configuration
  files.
- Understand idempotence and why scripts must be safe to run
  repeatedly.
- Use exit codes for control flow.
- Separate code from data by loading an external configuration file.
- Enforce a desired state instead of applying one-time fixes.
- Use golden copies and integrity verification to detect and revert
  unauthorized changes.
- Monitor services and restart them automatically when they crash.
- Enforce a network policy by killing processes on unauthorized ports.
- Write systemd service units to define what to run.
- Write systemd timer units to schedule execution.
- Understand the advantages of systemd timers over cron, including
  logging and dependencies.
- Produce JSON logs ready for SIEM ingestion, with ISO 8601
  timestamps and log levels.
  
## Practical Tasks
 
Tasks 0 to 6 are practical exercises involving Linux commands, Bash
scripts and systemd units.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | Configuration Loader | Create sentinel.conf and a script that sources it safely and validates its variables. |
| 1 | The Service Healer | Write check_services to restart monitored services when they are not running. |
| 2 | The Integrity Checker | Write check_integrity to compare MD5 hashes with golden copies and restore modified files. |
| 3 | The Port Whitelist | Write check_ports to kill the processes listening on ports that are not allowed. |
| 4 | The JSON Logger | Write a log function that appends a JSON entry to /var/log/sentinel.log for every action. |
| 5 | The Service Unit | Create the sentinel.service systemd unit to run Sentinel. |
| 6 | The Timer Unit | Create sentinel.timer to run Sentinel every 5 minutes, and a script to install it. |
 
## Theoretical Review
 
The tasks 7 to 9 consist of theoretical questions to test
understanding of automation and scripting concepts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 7 | Review: Race Conditions | Understand the TOCTOU vulnerability between checking and restoring a file. |
| 8 | Review: Systemd vs Cron | Understand the advantages of systemd timers over cron and when cron is still better. |
| 9 | Review: Security Automation | Understand why exit codes must be checked and how scripts fail silently without it. |
 
## Tools & Technologies
 
- **Linux:** Operating system and command-line environment.
- **Bash:** Writing the Sentinel agent, functions and configuration.
- **systemd:** Service units, timer units and persistence across reboots.
- **pgrep:** Checking whether a service is running.
- **md5sum:** Verifying the integrity of critical files.
- **ss / kill:** Listing listening ports and terminating rogue processes.
- **JSON / ISO 8601:** Structured logging for SIEM ingestion.
- **systemctl:** Reloading, enabling and starting units.

## Key Takeaways
 
This project helped me understand that stability is not a state, it
is a process: configurations drift and services crash, so a system
needs an automated agent that continuously brings it back to the
desired state.
 
I gained practical experience building Sentinel, a Bash agent that
reads an external configuration, restarts services, restores files
from golden copies, kills rogue listeners, logs every action in JSON
and runs automatically through systemd.
 
It also reinforced the importance of separating code from data,
writing idempotent scripts, checking exit codes, and producing
structured logs that a SIEM can ingest and correlate.