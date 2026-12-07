#!/bin/bash
lsof -nPi :$1 -sTCP:LISTEN | awk 'NR>1 {print $1}' | sort -u
