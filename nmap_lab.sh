#!/bin/bash

# Interactive Nmap Learning Lab
clear
echo "=== NMAP PRACTICAL LEARNING LAB ==="
echo "Safe environment using your own network"
echo

YOUR_IP="192.168.29.62"
NETWORK="192.168.29.0/24"

while true; do
    echo "Choose a lesson:"
    echo "1. Host Discovery (Find devices on network)"
    echo "2. Port Scanning Basics"
    echo "3. Service Detection"
    echo "4. Timing Options"
    echo "5. Output Formats"
    echo "6. NSE Scripts"
    echo "7. Free Practice Mode"
    echo "8. Exit"
    echo
    read -p "Enter choice (1-8): " choice

    case $choice in
        1)
            echo
            echo "=== LESSON 1: HOST DISCOVERY ==="
            echo "Finding live devices on your network..."
            echo "Command: nmap -sn $NETWORK"
            echo
            nmap -sn $NETWORK
            echo
            echo "This shows all active devices on your network."
            read -p "Press Enter to continue..."
            ;;
        2)
            echo
            echo "=== LESSON 2: PORT SCANNING ==="
            echo "Scanning your own device for open ports..."
            echo
            echo "a) Quick scan (top 100 ports):"
            echo "Command: nmap --top-ports 100 $YOUR_IP"
            nmap --top-ports 100 $YOUR_IP
            echo
            echo "b) Specific ports:"
            echo "Command: nmap -p 22,80,443,3306 $YOUR_IP"
            nmap -p 22,80,443,3306 $YOUR_IP
            echo
            read -p "Press Enter to continue..."
            ;;
        3)
            echo
            echo "=== LESSON 3: SERVICE DETECTION ==="
            echo "Detecting services and versions..."
            echo "Command: nmap -sV $YOUR_IP"
            echo
            nmap -sV $YOUR_IP
            echo
            echo "This shows what services are running on open ports."
            read -p "Press Enter to continue..."
            ;;
        4)
            echo
            echo "=== LESSON 4: TIMING OPTIONS ==="
            echo "Different scan speeds..."
            echo
            echo "a) Slow scan (T1):"
            echo "Command: nmap -T1 -p 80,3306 $YOUR_IP"
            nmap -T1 -p 80,3306 $YOUR_IP
            echo
            echo "b) Fast scan (T4):"
            echo "Command: nmap -T4 -p 80,3306 $YOUR_IP"
            nmap -T4 -p 80,3306 $YOUR_IP
            echo
            read -p "Press Enter to continue..."
            ;;
        5)
            echo
            echo "=== LESSON 5: OUTPUT FORMATS ==="
            echo "Saving scan results..."
            echo "Command: nmap -oN normal_output.txt $YOUR_IP"
            nmap -oN normal_output.txt $YOUR_IP
            echo
            echo "Results saved to normal_output.txt"
            echo "View with: cat normal_output.txt"
            echo
            read -p "Press Enter to continue..."
            ;;
        6)
            echo
            echo "=== LESSON 6: NSE SCRIPTS ==="
            echo "Using Nmap scripts for additional info..."
            echo
            echo "a) Default scripts:"
            echo "Command: nmap -sC -p 80 $YOUR_IP"
            nmap -sC -p 80 $YOUR_IP
            echo
            echo "b) Specific script:"
            echo "Command: nmap --script banner $YOUR_IP"
            nmap --script banner $YOUR_IP
            echo
            read -p "Press Enter to continue..."
            ;;
        7)
            echo
            echo "=== FREE PRACTICE MODE ==="
            echo "Try your own commands! Your safe targets:"
            echo "- Your IP: $YOUR_IP"
            echo "- Localhost: 127.0.0.1"
            echo "- Network range: $NETWORK"
            echo
            echo "Example commands to try:"
            echo "nmap -A $YOUR_IP"
            echo "nmap -sU -p 53,67,68 $YOUR_IP"
            echo "nmap --script vuln $YOUR_IP"
            echo
            echo "Type 'exit' to return to menu"
            while true; do
                read -p "nmap> " cmd
                if [ "$cmd" = "exit" ]; then
                    break
                fi
                eval "$cmd"
            done
            ;;
        8)
            echo "Happy scanning! Remember: Only scan networks you own."
            exit 0
            ;;
        *)
            echo "Invalid choice. Please enter 1-8."
            ;;
    esac
    echo
done
