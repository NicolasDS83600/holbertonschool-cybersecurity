#!/bin/bash

dpkg -s $1 2>/dev/null | grep -q '^Status: install ok installed$' || apt-get install -y $1
cp $2 "$2.bak" || exit 1
grep -q "pam_pwquality\.so" $2 || sed -i '/pam_unix\.so/i password requisite pam_pwquality.so retry=3' $2
sed -i '/pam_pwquality\.so/s/$/ minlen=12 minclass=3/' $2
