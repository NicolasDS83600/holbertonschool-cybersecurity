#!/bin/bash
awk -v date="$(date -d '30 minutes ago' '+%b %d %H:%M:%S')" '/sshd/ && substr($0, 1, 15) >= date' $1
