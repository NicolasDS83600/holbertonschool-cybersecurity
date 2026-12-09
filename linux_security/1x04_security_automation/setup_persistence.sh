#!/bin/bash

set -euo pipefail

cp sentinel.service /etc/systemd/system/
cp sentinel.timer /etc/systemd/system/
systemctl daemon-reload
systemctl enable sentinel.timer
systemctl start sentinel.timer
