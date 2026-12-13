
#!/bin/bash

# Configuration
SOURCE_DIR="file.db"
BACKUP_DIR="$HOME/backups"
TIMESTAMP=$(date +%F-%H-%M)
BACKUP_NAME="documents-$TIMESTAMP.tar.gz"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Check source file
if [ ! -f "$SOURCE_DIR" ]; then
    echo "Error: Database file not found!"
    exit 1
fi

# Create compressed backup
if tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR"; then
    echo "Backup completed: $BACKUP_DIR/$BACKUP_NAME"
else
    echo "Backup failed!"
    exit 1
fi

# Delete backups older than 7 days
find "$BACKUP_DIR" -type f -name "documents-*.tar.gz" -mtime +7 -delete
