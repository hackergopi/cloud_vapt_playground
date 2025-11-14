#!/bin/bash
set -e
TARGET_IP=$1
OUTDIR=~/reports/$(date +%F_%T)
mkdir -p ${OUTDIR}

# nmap quick + scripts
nmap -sC -sV -oA ${OUTDIR}/nmap ${TARGET_IP}

# nikto
nikto -h http://${TARGET_IP} -output ${OUTDIR}/nikto.txt

# gobuster for common directories (wordlist required)
if command -v gobuster >/dev/null 2>&1; then
  gobuster dir -u http://${TARGET_IP} -w /usr/share/wordlists/dirb/common.txt -o ${OUTDIR}/gobuster.txt
fi

# curl basic checks
curl -s -D ${OUTDIR}/headers.txt http://${TARGET_IP} -o /dev/null

echo "Scan outputs saved to ${OUTDIR}"
