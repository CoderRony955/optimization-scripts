#!/bin/bash

echo "(1) Checking system integrity..."

if command -v debsums &> /dev/null; then
    sudo debsums -s
elif command -v rpm &> /dev/null; then
    sudo rpm -Va
elif command -v brew &> /dev/null; then
    brew doctor
else
    echo "No package verification tool found"
fi

echo "(2) Cleaning temporary and cache files..."
sudo rm -rf /tmp/*
sudo rm -rf ~/.cache/*

echo "(3) Updating and fixing packages..."
if command -v apt &> /dev/null; then
    sudo apt update && sudo apt upgrade -y
    sudo apt install -f
elif command -v yum &> /dev/null; then
    sudo yum check
    sudo yum update -y
elif command -v brew &> /dev/null; then
    brew update && brew upgrade
fi

echo "(4) Checking disk for errors (may require reboot)..."
sudo fsck -Af -M

echo "(5) Flushing DNS cache..."

# macOS
if [[ "$OSTYPE" == "darwin"* ]]; then
    sudo dscacheutil -flushcache
    sudo killall -HUP mDNSResponder
# Linux (systemd)
elif command -v systemd-resolve &> /dev/null; then
    sudo systemd-resolve --flush-caches
fi

echo "(6) Running malware scan (ClamAV required)..."
if command -v clamscan &> /dev/null; then
    clamscan -r ~
else
    echo "ClamAV not installed. Install with: sudo apt install clamav"
fi

echo "Done!"
read -p "Press enter to continue..."