#!/bin/bash
IFS=. read -r o1 o2 o3 o4 <<< "$1"; ip=$(( (o1<<24) + (o2<<16) + (o3<<8) + o4 )); mask=$(( 0xFFFFFFFF << (32 - $2) )); first=$(( (ip & mask) + 1 )); last=$(( (ip | ~mask) - 1 )); echo -n "$(( (first>>24)&255 )).$(( (first>>16)&255 )).$(( (first>>8)&255 )).$(( first&255 )) - $(( (last>>24)&255 )).$(( (last>>16)&255 )).$(( (last>>8)&255 )).$(( last&255 ))"
