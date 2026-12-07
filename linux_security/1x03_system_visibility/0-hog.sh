#!/bin/bash
ps -eo pid,comm --sort=-%cpu --no-headers | head -1 | xargs
