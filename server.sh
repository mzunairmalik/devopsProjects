#!/bin/bash

echo "================================================="
echo "              SERVER PERFORMANCE STATS           "
echo "================================================="
echo ""

# ---------------------------------------
# Basic System Info
# ---------------------------------------
echo "Hostname: $(hostname)"
echo "Kernel Version: $(uname -r)"

if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "OS Version: $PRETTY_NAME"
else
    echo "OS Version: $(uname -o)"
fi

echo ""
echo "Last Reboot: $(who -b | awk '{print $3, $4}')"
echo ""

# ---------------------------------------
# Uptime & Load
# ---------------------------------------
echo "System Uptime:"
uptime -p
echo ""

echo "Load Average:"
uptime | awk -F'load average:' '{print $2}'
echo ""

# ---------------------------------------
# CPU Usage
# ---------------------------------------
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d. -f1)
CPU_USAGE=$((100 - CPU_IDLE))

echo "CPU Usage: $CPU_USAGE%"
echo ""

# ---------------------------------------
# Memory Usage
# ---------------------------------------
read TOTAL USED FREE <<< $(free -m | awk '/Mem:/ {print $2, $3, $4}')
MEM_PERCENT=$((USED * 100 / TOTAL))

echo "Memory Usage:"
echo "Total: ${TOTAL}MB"
echo "Used: ${USED}MB"
echo "Free: ${FREE}MB"
echo "Usage: ${MEM_PERCENT}%"
echo ""

# ---------------------------------------
# Disk Usage (All Partitions)
# ---------------------------------------
echo "Disk Usage:"
df -h --output=source,size,used,avail,pcent,target | grep '^/dev'
echo ""

# ---------------------------------------
# Total Processes
# ---------------------------------------
echo "Total Running Processes: $(ps -e --no-headers | wc -l)"
echo ""

# ---------------------------------------
# Top 5 Processes by CPU
# ---------------------------------------
echo "Top 5 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo ""

# ---------------------------------------
# Top 5 Processes by Memory
# ---------------------------------------
echo "Top 5 Processes by Memory Usage:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo ""

# ---------------------------------------
# Logged In Users
# ---------------------------------------
echo "Currently Logged In Users:"
who
echo ""

# ---------------------------------------
# Failed Login Attempts
# ---------------------------------------
if [ -f /var/log/auth.log ]; then
    echo "Last 5 Failed Login Attempts:"
    grep "Failed password" /var/log/auth.log | tail -5
elif [ -f /var/log/secure ]; then
    echo "Last 5 Failed Login Attempts:"
    grep "Failed password" /var/log/secure | tail -5
else
    echo "Authentication log file not found."
fi

echo ""
echo "================================================="
echo "                END OF REPORT                    "
echo "================================================="
