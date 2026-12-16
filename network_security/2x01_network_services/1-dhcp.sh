#!/bin/bash
nmcli -f DHCP4.OPTION device show | grep -oP 'dhcp_server_identifier = \K[0-9.]+'
