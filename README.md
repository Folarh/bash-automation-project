
# Bash Automation Project

## Project Overview

This project contains three Bash scripts developed
to automate common Linux system administration tasks.

The scripts run on Ubuntu Linux using WSL2.

## Project Structure

bash-automation-project/
|
|-- scripts/
|   |-- backup.sh
|   |-- disk-check.sh
|   |-- server-health.sh
|
|-- README.md

## Scripts and Their Functions

### 1. Backup Automation
File: backup.sh

Creates compressed backups of the project directory
and stores them in a separate backup folder.

### 2. Disk Space Monitoring
File: disk-check.sh

Monitors disk usage and displays a warning when
disk utilization reaches 80% or above.

### 3. Server Health Monitoring
File: server-health.sh

Monitors:
- CPU usage
- RAM usage
- Disk usage
- System uptime

## Technologies Used

- Bash Scripting
- Ubuntu Linux
- Windows Subsystem for Linux (WSL2)
- Git
- GitHub

## How to Run

Navigate to the scripts directory:

cd scripts

Give execution permissions:

chmod +x *.sh

Run each script:

./backup.sh

./disk-check.sh

./server-health.sh

## Project Status

All three scripts have been created and tested
successfully on Ubuntu WSL2.

