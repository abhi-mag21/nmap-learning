# Nmap Learning Repository

A comprehensive collection of nmap learning materials, practice commands, and interactive labs for network discovery and security auditing.

## 📁 Repository Contents

### Core Files
- **`nmap-commands-used.md`** - All commands I practiced with results and analysis
- **`nmap_cheatsheet.txt`** - Quick reference for common nmap commands
- **`nmap_study_guide.md`** - Complete 4-week study guide with exercises
- **`nmap_lab.sh`** - Interactive learning lab with 6 structured lessons

### Generated Files
- **`normal_output.txt`** - Sample nmap scan output (created during practice)

## 🚀 Quick Start

### Prerequisites
```bash
# Install nmap
sudo apt update && sudo apt install -y nmap

# Make lab script executable
chmod +x nmap_lab.sh
```

### Run Interactive Lab
```bash
./nmap_lab.sh
```

### View Quick Reference
```bash
cat nmap_cheatsheet.txt
```

## 📚 Learning Path

### 1. Start with Basics
- Read `nmap_study_guide.md` for concepts
- Use `nmap_cheatsheet.txt` for quick commands
- Practice with `nmap_lab.sh` interactive lessons

### 2. Hands-on Practice
The lab covers 6 essential lessons:
1. **Host Discovery** - Find devices on network
2. **Port Scanning** - Identify open ports
3. **Service Detection** - Discover running services
4. **Timing Options** - Control scan speed
5. **Output Formats** - Save scan results
6. **NSE Scripts** - Advanced scanning with scripts

### 3. Review Results
- Check `nmap-commands-used.md` for real examples
- Analyze the practical results and discoveries

## 🛡️ Safety & Ethics

### ⚠️ Important Guidelines
- **Only scan networks you own or have explicit permission to test**
- **Unauthorized scanning may be illegal in your jurisdiction**
- **Always get written permission for penetration testing**

### Safe Practice Targets
- `127.0.0.1` (localhost)
- Your own IP address
- Your local network (with permission)
- Intentionally vulnerable VMs (Metasploitable, DVWA)

## 🔧 Command Categories

### Host Discovery
```bash
nmap -sn 192.168.1.0/24    # Ping scan
nmap -sL 192.168.1.0/24    # List targets
```

### Port Scanning
```bash
nmap target                # Basic scan
nmap -p 80,443 target      # Specific ports
nmap --top-ports 100 target # Top ports
```

### Service Detection
```bash
nmap -sV target            # Version detection
nmap -O target             # OS detection
nmap -A target             # Aggressive scan
```

### Advanced Options
```bash
nmap -T4 target            # Fast timing
nmap -sC target            # Default scripts
nmap --script vuln target  # Vulnerability scripts
```

## 📊 My Learning Results

### Network Discovery
- Discovered 5 active devices on local network
- Identified router at 192.168.29.1
- Mapped network topology

### Service Analysis
- **Port 80**: nginx web server (ONLYOFFICE Docs)
- **Port 3306**: MySQL database with access restrictions
- **Port 8000**: Unknown HTTP service

### Performance Insights
- T1 timing: 45 seconds for 2 ports (stealth)
- T4 timing: 0.09 seconds for 2 ports (fast)
- Network scan: 3.49 seconds for 256 addresses

## 🎯 Next Steps

### Advanced Topics to Explore
- Firewall evasion techniques
- Custom NSE script development
- Large-scale scanning with Masscan
- Integration with vulnerability scanners
- Network defense and IDS evasion

### Recommended Practice
- Set up virtual lab environment
- Practice on Metasploitable VM
- Join CTF competitions
- Contribute to security research

## 📖 Additional Resources

### Learning Platforms
- [Nmap Official Documentation](https://nmap.org/docs.html)
- [TryHackMe Nmap Room](https://tryhackme.com)
- [HackTheBox Academy](https://academy.hackthebox.com)

### Books & References
- "Nmap Network Scanning" by Gordon Lyon
- "The Web Application Hacker's Handbook"
- SANS penetration testing courses

## 🤝 Contributing

Feel free to:
- Suggest improvements to the learning materials
- Add new practice scenarios
- Share interesting scan results (anonymized)
- Report issues or bugs in scripts

## 📄 License

This repository is for educational purposes only. Use responsibly and ethically.

---

**Remember**: Great power comes with great responsibility. Always scan ethically and legally! 🛡️
