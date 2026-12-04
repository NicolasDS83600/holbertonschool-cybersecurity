#!/bin/bash
awk -F: '$3 < 1000 && $1 != "root" && ($7 == "/bin/sh" || $7 == "/bin/bash") { print $1 }' $1
