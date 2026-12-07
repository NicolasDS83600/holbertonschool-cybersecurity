# System Visibility
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
focuses on the dynamic state of a Linux system: processes, network
sockets and logs.
 
The goal is to move beyond static files and see the execution flow of
a machine: tracking PIDs, correlating them with network sockets,
terminating rogue processes using kernel signals and reading the logs
to understand what happened.
 
The project uses a realistic scenario, "The Crypto-Jacking". ACME
Corp's main web server is sluggish, with the CPU pegged at 100%. A
crypto-miner is suspected: it hides behind a generic process name,
listens on a random high port and respawns when killed. The tasks
involve writing Bash scripts to identify the rogue processes, map
them to their open ports, terminate them with the appropriate signals
and investigate the logs to determine how it started.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Understand the process hierarchy: PID, PPID and process states
  (Running, Sleeping, Zombie).
- Read process data directly from the /proc filesystem, where ps and
  top get their information.
- Determine which user launched a process.
- Identify the process using the most CPU and detect zombie
  processes.
- Trace a process back to its origin through its parent process.
- Use SIGTERM to ask a process to stop gracefully, and SIGKILL to
  force it.
- Freeze and resume a process with SIGSTOP and SIGCONT for forensic
  analysis.
- Understand why malware can ignore SIGTERM but not SIGKILL.
- List listening sockets and understand socket states (LISTEN,
  ESTABLISHED, TIME_WAIT).
- Map a port to the process that owns it using ss and lsof.
- Query logs with time filters, with and without journalctl.
- Search kernel messages for low-level faults without relying on
  dmesg.
- Monitor logs in real time while an attack is happening.

## Practical Tasks
 
Tasks 0 to 11 are practical exercises involving Linux commands and
Bash scripts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | The CPU Hog | Identify the process using the most CPU and output its PID and command name. |
| 1 | The /proc Truth | Read the environment variables of a process from /proc/<PID>/environ. |
| 2 | The Zombie Hunter | List the PIDs of all zombie (defunct) processes. |
| 3 | The Family Tree | Output the parent process ID (PPID) of a given process. |
| 4 | The Polite Request | Terminate a process gracefully by sending SIGTERM. |
| 5 | The Terminator | Force-kill an unresponsive process by sending SIGKILL. |
| 6 | The Pause | Freeze a process for forensic analysis by sending SIGSTOP. |
| 7 | The Listener | List all listening TCP sockets on IPv4, sorted numerically. |
| 8 | Port to PID | Identify the name of the process listening on a given port. |
| 9 | User to Process | Output the username of the owner of a given process. |
| 10 | The Time Machine | Print the sshd lines of the last 30 minutes from /var/log/auth.log. |
| 11 | The Kernel Ring | Search the kernel logs for segfault lines without using dmesg. |
 
## Theoretical Review
 
The tasks 12 to 14 consist of theoretical questions to test
understanding of process, network and log concepts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 12 | Review: The Unkillable PID 1 | Understand why PID 1 cannot be killed with kill -9 and why it is special. |
| 13 | Review: TCP vs UDP Sockets | Understand the LISTEN state and how UDP "listening" differs from TCP. |
| 14 | Review: Real-time Monitoring | Choose the right command to follow a log in real time and explain why. |
 
## Tools & Technologies
 
- **Linux:** Operating system and command-line environment.
- **Bash:** Writing scripts and automating tasks.
- **ps / top / /proc:** Inspecting processes and their data.
- **kill / signals:** Terminating, freezing and resuming processes.
- **ss / lsof / netstat:** Listing sockets and mapping ports to processes.
- **journalctl / dmesg:** Querying system and kernel logs.
- **grep / awk / sed / tr:** Filtering and transforming command output.
- **tail:** Following log files in real time.
- **/var/log/auth.log / kern.log:** Authentication and kernel log files.

## Key Takeaways
 
This project helped me understand that you cannot kill what you
cannot see: securing a system starts with knowing which processes are
running, which ports they hold open and what the logs say about them.
 
I gained practical experience writing Bash scripts that inspect
processes, read data straight from /proc, map ports to processes and
owners, send the right signals to rogue processes and search logs by
time and by keyword.
 
It also reinforced the importance of asking a process to stop before
forcing it, freezing a suspicious process to preserve evidence, and
relying on the kernel's view of the system rather than on tools that
malware can tamper with.
 