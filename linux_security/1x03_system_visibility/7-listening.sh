#!/bin/bash
ss -t4lnH | awk -F'[ :]+' '{print $5}' | sort -nu
