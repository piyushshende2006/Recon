# 🔍 SubRecon Automation Script

A simple Bash automation script for subdomain enumeration, alive host detection, screenshot capturing, and full port scanning.

This tool is useful for bug bounty hunters and penetration testers who want a quick reconnaissance workflow in one command.

---

## 🚀 Features

- Subdomain enumeration using:
  - `subfinder`
  - `assetfinder`
- Removes duplicate subdomains automatically
- Detects alive subdomains using `httprobe`
- Takes screenshots of live hosts using `gowitness`
- Performs full TCP port scan using `nmap -p-`
- Creates organized output directory structure

---

## 📂 Output Structure

When you run the script with a domain, it creates:

```
target.com/
├── subdomains/
│   ├── found.txt
│   └── alive.txt
├── screenshots/
└── scan/
    └── nmap.txt
```

---

## ⚙️ Usage

```bash
chmod +x recon.sh
./recon.sh example.com
```

Replace `example.com` with your target domain.

---


---

## ⚠️ Disclaimer

This tool is intended for educational purposes and authorized security testing only.  
Do not use against targets without proper permission.
