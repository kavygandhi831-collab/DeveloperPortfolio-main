
#!/bin/bash

# DeveloperPortfolio Backup Script

PROJECT_DIR="$HOME/DeveloperPortfolio"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="$BACKUP_DIR/DeveloperPortfolio_$TIMESTAMP.tar.gz"

echo "=================================="
echo "   DEVELOPER PORTFOLIO BACKUP"
echo "=================================="

# Check project directory
if [ ! -d "$PROJECT_DIR" ]; then
    echo "Error: Project directory not found!"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

echo "Creating backup..."

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$HOME" DeveloperPortfolio; then
    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP_FILE"
    echo "Backup size:"
    du -h "$BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi

echo "=================================="
echo "       BACKUP FINISHED"
echo "=================================="


#!/bin/bash

# Author: Sarthak Singh
# Backup Automation Script

# Check whether source directory is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <source_directory>"
    exit 1
fi

SOURCE="$1"

# Validate source directory
if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortBackup"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

# Create archive
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# Check backup result
if [ $? -eq 0 ]; then
    echo "$(date): Backup successful - $ARCHIVE" >> "$BACKUP_DIR/backup.log"
    echo "Backup completed successfully!"
    echo "Archive: $ARCHIVE"
else
    echo "$(date): Backup failed - $SOURCE" >> "$BACKUP_DIR/backup.log"
    echo "Backup failed!"
    exit 1
fi
