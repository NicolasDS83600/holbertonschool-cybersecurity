#!/bin/bash
ip addr show tun0 | awk '{split($4, a, "/"); print a[1]}'
