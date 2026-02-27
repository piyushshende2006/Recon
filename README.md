🔍 SubRecon Automation Script
A simple Bash automation script for subdomain enumeration, alive host detection, screenshot capturing, and full port scanning.
This tool is useful for bug bounty hunters and penetration testers who want a quick reconnaissance workflow in one command.

🚀 Features

Subdomain enumeration using:
subfinder
assetfinder
Remove duplicates automatically
Detect alive subdomains (httprobe)
Take screenshots of live hosts (gowitness)
Perform full TCP port scan (nmap -p-)
Organized output directory structure


📂 Output Structure

When you run the script with a domain, it creates:

target.com/
 ├── subdomains/
 │    ├── found.txt
 │    └── alive.txt
 ├── screenshots/
 └── scan/
      └── nmap.txt


⚙️ Usage

chmod +x recon.sh
./recon.sh example.com

Replace example.com with your target domain.
