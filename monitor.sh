#!/bin/bash

DATE=$(date "+%Y-%m-%d %H:%M:%S")

echo "===== $DATE ====="

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
echo "CPU Usage: $CPU%"

# Memory Usage
MEM=$(free -h | awk '/Mem:/ {print $3 "/" $2}')
echo "Memory Usage: $MEM"

# Disk Usage
DISK=$(df -h / | awk 'NR==2 {print $3 "/" $2 " (" $5 ")"}')
echo "Disk Usage: $DISK"

echo "-----------------------------"

# 🚨 ALERT SYSTEM

# Check CPU > 80%
if (( $(echo "$CPU > 80" | bc -l) )); then
  echo "⚠️ [$DATE] High CPU Usage: $CPU%" >> alert.txt
fi
