#!/bin/bash

sed -i -E '/^#?\s*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)\b/d' $1

cat << EOF >> $1
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
EOF

sshd -t -f $1 && { service ssh reload 2>/dev/null || service sshd reload 2>/dev/null || true; }
