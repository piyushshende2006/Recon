#!/bin/bash

domain=$1
RED="\033[1;31m"
RESET="\033[0m"

subdomain_path=$domain/subdomains
screenshot_path=$domain/screenshots
scan_path=$domain/scan

mkdir -p "$subdomain_path"
mkdir -p "$screenshot_path"
mkdir -p "$scan_path"

echo -e "${RED} [+] Launching Subfinder ... ${RESET}"
subfinder -d "$domain" > "$subdomain_path/found.txt"

echo -e "${RED} [+] Launching assetfinder ... ${RESET}"
assetfinder --subs-only "$domain" | grep "$domain" >> "$subdomain_path/found.txt"

echo -e "${RED} [+] Finding alive subdomains ... ${RESET}"
cat "$subdomain_path/found.txt" \
    | sort -u \
    | httprobe -prefer-https \
    | sed 's/https\?:\/\///' \
    | tee "$subdomain_path/alive.txt"

echo -e "${RED} [+] Taking Screenshots of alive subdomains ... ${RESET}"
gowitness scan file -f "$subdomain_path/alive.txt" --screenshot-path "$screenshot_path"

echo -e "${RED} [+] Running nmap on alive subdomains ... ${RESET}"
nmap -iL "$subdomain_path/alive.txt" -T4 -p- -oN "$scan_path/nmap.txt"
