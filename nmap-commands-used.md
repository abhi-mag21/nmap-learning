# Nmap Commands Used in Learning Lab

## Overview
This document contains all the nmap commands I practiced during my learning session.

## Host Discovery Commands
```bash
# Find live hosts on network
nmap -sn 192.168.29.0/24

# Results: Found 5 active devices (192.168.29.1, .4, .8, .62, .248)
```

## Port Scanning Commands
```bash
# Basic scan (top 1000 ports)
nmap 192.168.29.62

# Quick scan (top 100 ports)
nmap --top-ports 100 192.168.29.62

# Specific ports scan
nmap -p 22,80,443,3306 192.168.29.62

# Results: Found open ports 80, 3306, 8000
```

## Service Detection Commands
```bash
# Version detection on target IP
nmap -sV 192.168.29.62

# Version detection on localhost
nmap -sV localhost

# Results: nginx on port 80, MySQL on 3306, unknown service on 8000
```

## Timing Options Commands
```bash
# Slow scan (T1 timing)
nmap -T1 -p 80,3306 192.168.29.62

# Fast scan (T4 timing)
nmap -T4 -p 80,3306 192.168.29.62

# Results: T1 took 45 seconds, T4 took 0.09 seconds
```

## Output Format Commands
```bash
# Save results to normal text file
nmap -oN normal_output.txt 192.168.29.62

# Results: Created normal_output.txt with scan results
```

## NSE Script Commands
```bash
# Default scripts on specific port
nmap -sC -p 80 192.168.29.62

# Banner grabbing script
nmap --script banner 192.168.29.62

# Results: Discovered ONLYOFFICE Docs on port 80, MySQL banner info
```

## Key Discoveries
- **Network**: 192.168.29.0/24 with 5 active hosts
- **Open Ports**: 80 (nginx), 3306 (MySQL), 8000 (unknown HTTP)
- **Services**: ONLYOFFICE Docs Community Edition running
- **Security**: MySQL has connection restrictions
- **Performance**: T4 timing is 500x faster than T1 for small scans

## Safety Notes
- All scans performed on own network (192.168.29.0/24)
- Target was own device (192.168.29.62)
- No unauthorized scanning performed
