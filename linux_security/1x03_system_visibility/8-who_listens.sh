#!/bin/bash
ss -lnp sport = :$1 |awk -F'"' 'NR>1 {print $2}' | sort -u
