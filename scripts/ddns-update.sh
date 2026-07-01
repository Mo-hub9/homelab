#!/bin/bash
TOKEN="1eb5c93d-6866-4768-853f-64a4863f76eb"
SUBDOMAIN="nightingalelab"
LOG="/var/log/ddns-update.log"
RESULT=$(curl -s "https://www.duckdns.org/update?domains=${SUBDOMAIN}&token=${TOKEN}&ip=")
echo "$(date '+%Y-%m-%d %H:%M:%S') ${RESULT}" >> "${LOG}"

