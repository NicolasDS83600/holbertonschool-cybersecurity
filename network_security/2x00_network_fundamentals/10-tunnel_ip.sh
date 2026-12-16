#!/bin/bash
ip -4 -o addr show tun0 | awk '{split($4, a, "/"); print a[1]}'
