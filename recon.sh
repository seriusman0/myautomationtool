#!/bin/bash

if [ -z "$1" ]; then
    echo "Gunakan format: ./recon.sh <target.com>"
    exit 1
fi

TARGET=$1

echo "[*] Memulai recon untuk $TARGET"

mkdir -p $TARGET

echo "[*] Subdomain discovery..."
subfinder -d $TARGET -silent > $TARGET/subdomains.txt

echo "[*] Checking live hosts..."
cat $TARGET/subdomains.txt | httpx -silent > $TARGET/live_hosts.txt

echo "[*] Running nuclei scan..."
nuclei -l $TARGET/live_hosts.txt -silent -o $TARGET/nuclei_results.txt

echo "Done!"
