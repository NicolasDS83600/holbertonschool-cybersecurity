# Network Services: The Directory
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
focuses on two invisible but critical network services: DNS and DHCP.
 
DNS is the phonebook of the internet and DHCP is how a machine gets
its identity on a network. When they break or are compromised, nothing
looks wrong until it is too late: a lying resolver or a rogue DHCP
server can send users to an attacker's machine. The goal is to
understand how these protocols work, how they are attacked and how to
audit them from the command line.
 
The project uses a realistic scenario, "The Lost Emails". ACME Corp
has strange issues: some users cannot reach the internal portal,
emails to partners bounce with "domain not found" errors, a few
machines have the wrong DNS servers configured and one user swears
their browser went to a fake banking site. The tasks involve building
a diagnostic toolkit in Bash that identifies which DNS resolver and
DHCP server control a machine, queries specific DNS record types,
traces the resolution path from the root servers and tests for
dangerous misconfigurations such as open zone transfers.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Explain the difference between recursive and iterative DNS queries.
- Understand the DNS hierarchy: root servers, TLD servers and
  authoritative servers.
- Understand the main record types: A, AAAA, CNAME, MX, TXT, PTR, SOA
  and NS.
- Understand what TTL is and how DNS caching works.
- Understand how /etc/hosts can override DNS and why malware abuses
  it.
- Understand what SPF records are and how they prevent email
  spoofing.
- Understand what zone transfers are and why they are dangerous when
  misconfigured.
- Query a specific DNS server directly, bypassing the default
  resolver.
- Explain the DHCP DORA process: Discover, Offer, Request,
  Acknowledge.
- Understand what information DHCP provides (IP, gateway, DNS, lease
  time) and where lease information is stored on Linux.
- Understand how rogue DHCP attacks work.
- Use dig for DNS queries with various options.
- Parse /etc/resolv.conf and DHCP lease files.
- Perform reverse DNS lookups.
 
## Practical Tasks
 
Tasks 0 to 11 are practical exercises involving Linux commands and
Bash scripts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | The Resolver | Extract the IP address of the primary DNS nameserver currently in use. |
| 1 | The DHCP Server | Extract the IP address of the DHCP server that assigned the current lease. |
| 2 | The Hosts Override | Parse /etc/hosts and output the IPv4 address associated with localhost. |
| 3 | The A Record | Resolve a domain name to its IPv4 address (A record). |
| 4 | The CNAME | Return the target domain of the CNAME record of a domain. |
| 5 | The MX Record | Return the mail servers of a domain with their priority numbers. |
| 6 | The TXT Record | Return the raw TXT records of a domain (SPF, verification tokens). |
| 7 | Recursive Trace | Trace the DNS resolution and extract the IP of the first root nameserver that responded. |
| 8 | Reverse DNS | Return the domain name (PTR record) associated with an IP address. |
| 9 | The SOA | Return the primary name server from the SOA record of a domain. |
| 10 | Direct Query | Query a specific DNS server for the A record of a domain, bypassing the resolver. |
| 11 | Zone Transfer Check | Attempt a zone transfer (AXFR) against a DNS server to test for misconfiguration. |
 
## Theoretical Review
 
The tasks 12 to 16 are quizzes to test understanding of DNS and DHCP
concepts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 12 | Review: Recursive vs Iterative | Understand how a resolver does all the work of a recursive query. |
| 13 | Review: The Cache | Understand why users still see an old IP after a DNS record is updated. |
| 14 | Review: The Hosts File | Understand the effect of adding an entry to /etc/hosts. |
| 15 | Review: DHCP DORA | Understand the Discover, Offer, Request and Acknowledge steps of DHCP. |
| 16 | Review: CNAME vs A | Understand the difference between a CNAME record and an A record. |
 
## Tools & Technologies
 
- **Linux:** Operating system and command-line environment.
- **Bash:** Writing scripts and automating diagnostics.
- **dig:** Querying DNS records, tracing resolution and testing AXFR.
- **nslookup:** Interactive DNS troubleshooting.
- **/etc/resolv.conf / resolvectl:** Identifying the DNS resolver in use.
- **DHCP leases / nmcli / journalctl:** Identifying the DHCP server.
- **/etc/hosts:** Static hostname-to-IP mappings overriding DNS.
- **grep / awk / sed:** Parsing and filtering command output.
 
## Key Takeaways
 
This project helped me understand that DNS and DHCP are invisible
infrastructure: they work silently in the background, and when they
are compromised, everything the user does can be redirected without
any visible sign.
 
I gained practical experience identifying the resolver and DHCP server
of a machine, querying the main DNS record types, tracing resolution
from the root servers, performing reverse lookups and testing for open
zone transfers.
 
It also reinforced the importance of verifying who controls the naming
and addressing of a network, understanding how local overrides such as
/etc/hosts and caching affect resolution, and auditing services for
misconfigurations before an attacker does.
