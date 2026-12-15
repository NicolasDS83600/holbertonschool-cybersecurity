#!/bin/bash

# Convert IP ($1) to a 32-bit integer and create the subnet mask from CIDR ($2)
IFS=. read -r a b c d <<< "$1"
ip=$(( (a<<24) + (b<<16) + (c<<8) + d ))
mask=$(( 0xFFFFFFFF << (32 - $2) ))

# Compute first and last usable IPs and format output 
first=$(( (ip & mask) + 1 )); last=$(( (ip | ~mask) - 1 ))
echo "$(( (first>>24)&255 )).$(( (first>>16)&255 )).$(( (first>>8)&255 )).$(( first&255 )) - $(( (last>>24)&255 )).$(( (last>>16)&255 )).$(( (last>>8)&255 )).$(( last&255 ))"
