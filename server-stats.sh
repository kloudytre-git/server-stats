#!/bin/bash

echo "===================================="
echo "      Linux Server Performance"
echo "===================================="

# -----------------------------
# CPU Usage
# -----------------------------
cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

echo
echo "CPU Usage:"
printf "Used: %.2f%%\n" "$cpu_usage"

# -----------------------------
# Memory Usage
# -----------------------------
mem_total=$(free -m | awk '/Mem:/ {print $2}')
mem_used=$(free -m | awk '/Mem:/ {print $3}')
mem_free=$(free -m | awk '/Mem:/ {print $4}')
mem_percent=$(awk "BEGIN {printf \"%.2f\", ($mem_used/$mem_total)*100}")

echo
echo "Memory Usage:"
echo "Total: ${mem_total} MB"
echo "Used : ${mem_used} MB"
echo "Free : ${mem_free} MB"
echo "Usage: ${mem_percent}%"

# -----------------------------
# Disk Usage
# -----------------------------
disk_total=$(df -h / | awk 'NR==2 {print $2}')
disk_used=$(df -h / | awk 'NR==2 {print $3}')
disk_free=$(df -h / | awk 'NR==2 {print $4}')
disk_percent=$(df -h / | awk 'NR==2 {print $5}')

echo
echo "Disk Usage (/):"
echo "Total: $disk_total"
echo "Used : $disk_used"
echo "Free : $disk_free"
echo "Usage: $disk_percent"

# -----------------------------
# Top 5 Processes by CPU Usage
# -----------------------------
echo
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

# -----------------------------
# Top 5 Processes by Memory Usage
# -----------------------------
echo
echo "Top 5 Processes by Memory Usage:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo
echo "===================================="
echo "          Report Complete"
echo "===================================="
