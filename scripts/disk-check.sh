
#!/bin/bash

# Get disk usage percentage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "================================"
echo "       DISK SPACE MONITOR"
echo "================================"

echo "Current disk usage: $DISK_USAGE%"

# Check disk usage
if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk space is running low!"
else
    echo "Disk space is healthy."
fi

echo "================================"

