# Network Fundamentals: Architecture & Routing
 
## Project Description
 
This project, part of the Holberton School Cybersecurity curriculum,
focuses on the fundamentals of networking: binary and IP addressing,
subnetting, routing decisions and the practical layers of the OSI
model.
 
The goal is to understand how packets flow and how addressing works
at the bit level, because every attack traverses a network and every
defense protects one. Without this knowledge, a security professional
cannot read a packet header, calculate a subnet, pivot through
networks or design segmentation.
 
The project uses a realistic scenario, "The Blind Auditor". ACME Corp
has no network documentation: the diagrams are years out of date and
the previous network admin left abruptly. With only shell access to a
Linux workstation, the tasks involve building a toolkit of scripts
for IP mathematics, mapping the network from routing tables and ARP
caches, designing segmentation with VLSM and tracing how traffic
routes from source to destination.
 
## Learning Objectives
 
By completing this project, I learned how to:
- Convert decimal to binary and binary to decimal.
- Understand why IP addresses are 32 bits and what each octet
  represents.
- Understand how subnet masks work at the bit level.
- Convert between CIDR notation and dotted decimal masks.
- Calculate the Network ID from any IP address and mask.
- Calculate the Broadcast address from a Network ID and mask.
- Determine the usable host range of any subnet.
- Size subnets for a given number of hosts.
- Apply VLSM to efficiently allocate address space without overlap.
- Decide whether a destination is local or remote from the routing
  table.
- Understand why ARP is only used for local destinations.
- Understand how the routing table determines the next hop.
- Understand what TTL is and why packets have a limited lifespan.
- Understand why the gateway's MAC address is needed to reach the
  internet (Layer 2 and Layer 3 of the OSI model).
- Identify my own network identity, the default gateway and the path
  to a destination from the command line.
 
## Practical Tasks
 
Tasks 1 to 7 and 10 to 13 are practical exercises involving Linux
commands and Bash scripts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 1 | The Encoder (Dec2Bin) | Convert a decimal integer (0-255) to its zero-padded 8-bit binary representation. |
| 2 | The Decoder (Bin2Dec) | Convert an 8-bit binary string to its decimal integer. |
| 3 | The IP Parser | Convert an IPv4 address to its 32-bit binary representation, one octet at a time. |
| 4 | The Mask Generator | Translate a CIDR value into a dotted decimal subnet mask. |
| 5 | The Network ID | Calculate the Network ID from an IP address and a subnet mask. |
| 6 | The Broadcast Calculator | Calculate the broadcast address from an IP address and a subnet mask. |
| 7 | The Host Range | Output the first and last usable IP addresses of a subnet. |
| 10 | Tunnel Vision | Extract the IP address of the tun0 interface from the output of ip addr. |
| 11 | Local or Remote? | Use the routing table to decide whether a destination is LOCAL or REMOTE. |
| 12 | The Gateway Finder | Output the IP address of the default gateway. |
| 13 | Path Visualization | Count the number of hops between the machine and a target using traceroute or tracepath. |
 
## Theoretical Review
 
Tasks 0, 8, 9 and 14 to 21 are quizzes to test understanding of
addressing, subnetting and routing concepts.
 
| Task | Name | Description |
| ----------- | ----------- | ----------- |
| 0 | The Paper Byte | Convert the decimal values that build subnet masks to 8-bit binary by hand. |
| 8 | Sizing Strategy | Find the minimum CIDR needed for a given number of hosts. |
| 9 | The Segmentation Plan | Apply VLSM to split 192.168.100.0/24 into four non-overlapping subnets. |
| 14 | Review: The ARP Gap | Understand why a target's MAC address is missing from the ARP cache after a successful ping. |
| 15 | Review: The Routing Logic | Understand how a router chooses a route among the entries of its routing table. |
| 16 | Review: Security Layers | Understand how a firewall rule and a WAF rule protect at different layers. |
| 17 | Review: The "Connected" Route | Understand the route created automatically when an IP is assigned to an interface. |
| 18 | Review: No Gateway, No Party? | Understand the consequences of deleting the default gateway. |
| 19 | Review: Private vs Public | Understand private IP addresses and why two networks can use the same one. |
| 20 | Review: The Hardware Lie | Understand why pinging 127.0.0.1 works without any network connection. |
| 21 | Review: TTL Death | Understand what happens when the TTL of a packet reaches 0 along the path. |
 
## Tools & Technologies
 
- **Linux:** Operating system and command-line environment.
- **Bash:** Writing scripts and performing arithmetic and bitwise
  operations (AND, OR, NOT).
- **ip addr:** Inspecting network interfaces and their IP addresses.
- **ip route:** Reading the routing table and routing decisions.
- **arp:** Inspecting the ARP cache of local destinations.
- **traceroute / tracepath:** Tracing the path of packets to a target.
- **ping:** Testing connectivity and observing TTL.
- **CIDR / VLSM:** Notation and method used to design subnets.
 
## Key Takeaways
 
This project helped me understand that the network is not a tool you
use, the network is cybersecurity: every attack, defense and forensic
investigation relies on how packets flow and how addresses work at
the bit level.
 
I gained practical experience converting between binary and decimal,
calculating network IDs, broadcast addresses and host ranges,
designing a segmentation plan with VLSM, and using the command line
to find my IP, my gateway and the path to a destination.
 
It also reinforced the importance of understanding routing decisions,
local versus remote traffic and the role of ARP, TTL and the default
gateway before using any security tool on a network.
