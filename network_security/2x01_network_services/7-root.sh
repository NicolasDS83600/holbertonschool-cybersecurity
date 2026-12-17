#!/bin/bash
dig +trace "$1" | grep -oP 'Received .* from \K[0-9.]+' | head -n 1
