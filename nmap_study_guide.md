# Nmap Study Guide

## Basic Concepts

### What is Nmap?
- Network Mapper - open-source network discovery and security auditing tool
- Used for network inventory, managing service upgrade schedules, monitoring host/service uptime
- Works by sending packets and analyzing responses

### Key Features
- Host discovery (ping scanning)
- Port scanning
- Version detection
- OS detection
- Scriptable interaction with NSE (Nmap Scripting Engine)

## Essential Commands

### 1. Basic Host Discovery
```bash
# Ping scan - discover live hosts
nmap -sn 192.168.1.0/24

# Scan single host
nmap 192.168.1.1

# Scan multiple hosts
nmap 192.168.1.1-10
```

### 2. Port Scanning Types
```bash
# TCP SYN scan (default, stealthy)
nmap -sS target

# TCP connect scan (complete connection)
nmap -sT target

# UDP scan
nmap -sU target

# Comprehensive scan
nmap -sS -sU target
```

### 3. Port Specification
```bash
# Scan specific ports
nmap -p 22,80,443 target

# Scan port range
nmap -p 1-1000 target

# Scan all ports
nmap -p- target

# Top 1000 ports (default)
nmap target
```

### 4. Service and Version Detection
```bash
# Service version detection
nmap -sV target

# OS detection
nmap -O target

# Aggressive scan (OS, version, script, traceroute)
nmap -A target
```

### 5. Timing and Performance
```bash
# Timing templates (0-5, 0=slowest, 5=fastest)
nmap -T4 target

# Custom timing
nmap --min-rate 1000 --max-rate 5000 target
```

## Practical Exercises

### Exercise 1: Local Network Discovery
```bash
# Find your network range first
ip route | grep -E "192\.168|10\.|172\."

# Then scan your local network
nmap -sn 192.168.1.0/24
```

### Exercise 2: Port Scanning Practice
```bash
# Scan common ports on localhost
nmap -p 22,80,443,3306,5432 localhost

# Quick scan of top 100 ports
nmap --top-ports 100 localhost
```

### Exercise 3: Service Detection
```bash
# Detect services on open ports
nmap -sV localhost

# Combine with OS detection
nmap -O -sV localhost
```

## NSE (Nmap Scripting Engine)

### Common Script Categories
```bash
# Vulnerability scripts
nmap --script vuln target

# Default scripts
nmap -sC target

# Specific script
nmap --script ssh-brute target

# List available scripts
nmap --script-help all
```

### Useful Scripts
```bash
# HTTP enumeration
nmap --script http-enum target

# SMB enumeration
nmap --script smb-enum-shares target

# DNS enumeration
nmap --script dns-brute target
```

## Output Options

### Save Results
```bash
# Normal output
nmap target > scan_results.txt

# XML output (for tools)
nmap -oX scan.xml target

# Grepable output
nmap -oG scan.grep target

# All formats
nmap -oA scan_name target
```

## Safety and Ethics

### Legal Considerations
- Only scan networks you own or have permission to test
- Many organizations consider unauthorized scanning as hostile activity
- Always get written permission for penetration testing

### Stealth Techniques
```bash
# Slow scan to avoid detection
nmap -T1 target

# Fragment packets
nmap -f target

# Use decoys
nmap -D RND:10 target

# Spoof source port
nmap --source-port 53 target
```

## Advanced Techniques

### Firewall Evasion
```bash
# ACK scan (bypass stateless firewalls)
nmap -sA target

# FIN scan
nmap -sF target

# Xmas scan
nmap -sX target

# Idle scan (zombie scan)
nmap -sI zombie_host target
```

### Custom Scans
```bash
# Scan with custom flags
nmap --scanflags URGACKPSHRSTSYNFIN target

# IPv6 scanning
nmap -6 target

# Scan through proxy
nmap --proxies socks4://proxy:1080 target
```

## Study Plan

### Week 1: Basics
- Install and familiarize with nmap
- Practice host discovery on local network
- Learn basic port scanning techniques

### Week 2: Intermediate
- Master service and OS detection
- Learn NSE basics
- Practice output formatting

### Week 3: Advanced
- Study firewall evasion techniques
- Learn advanced NSE scripting
- Practice stealth scanning

### Week 4: Practical Application
- Combine techniques for comprehensive scans
- Practice on intentionally vulnerable systems (like Metasploitable)
- Learn to interpret and analyze results

## Practice Resources

### Safe Practice Environments
- VirtualBox/VMware with isolated networks
- Metasploitable (intentionally vulnerable Linux)
- DVWA (Damn Vulnerable Web Application)
- Your own systems with permission

### Learning Labs
- TryHackMe Nmap room
- HackTheBox Academy
- Cybrary courses
- SANS training materials

## Common Mistakes to Avoid

1. Scanning without permission
2. Using aggressive timing on production systems
3. Not understanding legal implications
4. Ignoring false positives/negatives
5. Not correlating results with other tools

## Next Steps

After mastering nmap:
- Learn Masscan for large-scale scanning
- Study Nessus for vulnerability assessment
- Explore Metasploit for exploitation
- Learn network analysis with Wireshark
- Study defensive techniques and IDS evasion
