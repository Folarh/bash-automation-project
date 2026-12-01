
#!/bin/bash

echo "=================================="
echo "       SERVER HEALTH REPORT"
echo "=================================="

echo "Date: $(date)"
echo "Hostname: $(hostname)"

# CPU usage
CPU_USAGE=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {
    for (i=1; i<=NF; i++) {
        if ($i ~ / id/) {
            gsub(/[^0-9.]/, "", $i)
            printf "%.2f", 100 - $i
        }
    }
}')

echo ""
echo "CPU Usage: $CPU_USAGE%"

# RAM usage
echo ""
echo "MEMORY USAGE:"
free -h

# Disk usage
echo ""
echo "DISK USAGE:"
df -h /

# System uptime
echo ""
echo "SYSTEM UPTIME:"
uptime

echo ""
echo "=================================="
echo "       REPORT COMPLETED"
echo "=================================="

