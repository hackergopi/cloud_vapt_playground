#!/bin/bash
set -e
SCAN_DIR=${1:-~/reports/last}
# parse nmap & nikto for common vulnerabilities (very simple parsing)
grep -i "vuln\|cve\|ssl" ${SCAN_DIR}/* || true
