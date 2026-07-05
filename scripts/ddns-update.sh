#!/bin/bash
source /opt/homelab/.env
SUBDOMAIN="nightingalelab"
LOG="/var/log/ddns-update.log"
RESULT=$(curl -s "https://www.duckdns.org/update?domains=${SUBDOMAIN}&token=${DUCKDNS_TOKEN}&ip=")
echo "$(date '+%Y-%m-%d %H:%M:%S') ${RESULT}" >> "${LOG}"

