#!/bin/bash
mkdir -p "$1" && chown root:"$2" "$1" && chmod 2750 "$1"
printf '/var/log/app/*.log {\n    daily\n    rotate 7\n    missingok\n    notifempty\n    create 0640 root %s\n}\n' "$2" > /etc/logrotate.d/app
