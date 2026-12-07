#!/bin/bash
ss -lnt4H | awk '{print $4}' | cut -d':' -f2 | sort -n
