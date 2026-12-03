# Shell Operations: IO, Redirections & Filters
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
focuses on the shell tools that let a security engineer process data
at scale: pipes, redirections, grep, sed, awk and xargs.
 
The goal is to move from running commands manually to extracting
meaning from large amounts of data, following the Unix philosophy:
small tools that do one thing well, chained together to do anything.
 
The project uses a realistic scenario, "The Forensic Needle". After a
breach at ACME Corp, the attacker disabled the SIEM, leaving only raw
data: a 2.1 GB Apache access.log, a 340 MB auth.log and a configs/
directory of 12,000 files. Using shell tools only (no Excel, no GUI),
the tasks involve writing Bash scripts that extract attack indicators,
anonymize data and automate system maintenance.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Explain stdin (0), stdout (1) and stderr (2) and redirect them.
- Understand how Linux treats everything as a file, including I/O
  streams.
- Chain commands with pipes instead of using temporary files.
- Compare command outputs using process substitution.
- Search with grep using basic and extended regular expressions.
- Edit streams with sed to search and replace without opening files.
- Process columnar data such as logs and CSVs with awk.
- Apply bulk operations on many files with xargs.
- Use sort, uniq, cut, tr and tee to complete a pipeline.
- Automate maintenance tasks with conditions, loops and exit codes.
- Extract timestamps, IPs and Indicators of Compromise from raw logs.
## Practical Tasks
 
Tasks 0 to 7 are practical exercises involving Linux commands and Bash
scripts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | The Global Redirector | Redirect stdout and stderr to a log file once, at the script level. |
| 1 | No Temp Files | Compare the username order in /etc/passwd using process substitution. |
| 2 | The Mass Processor | Rename all .log files to .log.old in bulk using xargs. |
| 3 | The Anonymizer | Replace every IPv4 address in a file with [REDACTED_IP] using sed. |
| 4 | The Advanced Filter | List files larger than 1024 bytes using ls -l and awk. |
| 5 | The User Cleaner | Lock the accounts listed in a file, after checking they exist with id. |
| 6 | The Port Waiter | Wait until a port is listening using an until loop. |
| 7 | The Log Rotator | Compress large logs into a backups/ directory and skip small ones. |
 
## Theoretical Review
 
The tasks 8 to 13 consist of theoretical questions to test
understanding of shell tools and concepts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 8 | Review: Grep vs Awk | Understand when to use grep versus awk and what each is best at. |
| 9 | Review: The Power of Pipe | Compare cat file \| grep with grep file in output and efficiency. |
| 10 | Review: Regex Anchors | Understand why an unanchored grep pattern can match unwanted lines. |
| 11 | Review: Sort and Uniq | Understand why sort must always be run before uniq. |
| 12 | Review: The Exit Code | Understand the value of $? and why it matters in if statements. |
| 13 | Review: Single vs Double Quotes | Understand how the shell expands variables in each type of quote. |
 
## Tools & Technologies
 
- **Linux:** Operating system and command-line environment.
- **Bash:** Writing scripts, loops and conditions.
- **Redirections / pipes:** Controlling and chaining input and output.
- **Process substitution:** Comparing outputs without temporary files.
- **grep / sed / awk:** Searching, editing and processing text streams.
- **xargs:** Converting input streams into command arguments.
- **sort / uniq / cut / tr / tee:** Supporting tools for pipelines.
- **diff:** Comparing two streams of data.
- **id / gzip:** Checking user accounts and compressing files.
## Key Takeaways
 
This project helped me understand how much the shell can do when its
small tools are combined, and why pipes and redirections are the daily
vocabulary of every security professional who works at scale.
 
I gained practical experience writing Bash scripts that filter logs,
anonymize sensitive data, perform bulk operations and automate
maintenance tasks, using regular expressions and exit codes to make
them reliable.
 
It also reinforced the importance of working without temporary files,
validating inputs before acting on them, and scripting repetitive work
instead of doing it by hand.