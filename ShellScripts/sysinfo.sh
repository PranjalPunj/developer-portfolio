#!/bin/bash

# System Information Report Script
# Author: PRANJAL PUNJ
# Roll No: 2601010005
# Date: 07/12/26

echo "============================================================"
echo "Name: PRANJAL PUNJ | Roll No: 2601010005 | Date: $(date)"
echo "============================================================"
echo ""

# CPU Model and Number of Cores
echo "--- CPU Information ---"
if command -v lscpu >/dev/null 2>&1; then
    CPU_MODEL=$(lscpu | grep -i "Model name:" | sed 's/Model name:[[:space:]]*//')
    CPU_CORES=$(lscpu | grep -i "^CPU(s):" | awk '{print $2}')
elif [ -f /proc/cpuinfo ]; then
    CPU_MODEL=$(grep -m1 "model name" /proc/cpuinfo | cut -d':' -f2 | sed 's/^[[:space:]]*//')
    CPU_CORES=$(grep -c "^processor" /proc/cpuinfo)
else
    # Fallback for Windows Git Bash / MSYS2
    CPU_MODEL=$(wmic cpu get name 2>/dev/null | sed -n '2p' | tr -d '\r')
    CPU_CORES=$NUMBER_OF_PROCESSORS
fi
echo "CPU Model      : ${CPU_MODEL:-Unknown}"
echo "Number of Cores: ${CPU_CORES:-Unknown}"
echo ""

# Total and Used Memory
echo "--- Memory Information ---"
if command -v free >/dev/null 2>&1; then
    free -h | awk '/^Mem:/ {print "Total Memory   : " $2 "
Used Memory    : " $3}'
else
    # Fallback for Windows Git Bash / MSYS2
    TOTAL_KB=$(wmic OS get TotalVisibleMemorySize 2>/dev/null | sed -n '2p' | tr -d '\r ')
    FREE_KB=$(wmic OS get FreePhysicalMemory 2>/dev/null | sed -n '2p' | tr -d '\r ')
    if [ -n "$TOTAL_KB" ] && [ -n "$FREE_KB" ]; then
        awk -v t="$TOTAL_KB" -v f="$FREE_KB" 'BEGIN {
            printf "Total Memory   : %.2f Gi
Used Memory    : %.2f Gi
", t/1048576, (t-f)/1048576
        }'
    else
        echo "Total Memory   : N/A"
        echo "Used Memory    : N/A"
    fi
fi
echo ""

# Top 3 Processes by CPU Usage
echo "--- Top 3 Processes by CPU Usage ---"
if ps -eo pid,comm,%cpu >/dev/null 2>&1; then
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
else
    # Fallback for Windows Git Bash (ps -W)
    ps -W | head -n 4
fi
echo ""

echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
