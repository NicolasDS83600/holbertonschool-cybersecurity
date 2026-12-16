#!/bin/bash
traceroute -n -w 1 -q 1 "$1" 2>/dev/null | tail -n +2 | wc -l
