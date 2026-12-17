#!/bin/bash
grep -oP '^[0-9.]+(?=\s+.*\blocalhost\b)' /etc/hosts | head -n 1
