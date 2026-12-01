#!/bin/bash

# Source directory
SOURCE="$HOME/bash-automation-project"

# Backup destination
DESTINATION="$HOME/backups"

# Create backup directory
mkdir -p "$DESTINATION"

# Generate timestamp
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Create compressed backup
tar -czf "$DESTINATION/backup-$DATE.tar.gz" "$SOURCE"

# Check backup result
if [ $? -eq 0 ]; then
    echo "Backup completed successfully!"
    echo "Backup saved in: $DESTINATION"
else
    echo "Backup failed!"
    exit 1
fi
