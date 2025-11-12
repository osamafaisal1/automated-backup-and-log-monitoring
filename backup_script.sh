#!/bin/bash
# ===============================
# Linux Backup Automation Script
# Author: Osama Faisal
# ===============================

# Variables
SRC_DIR="/var/www/html"
BACKUP_DIR="/home/ubuntu/linux-backup-project/backups"
S3_BUCKET="s3://my-linux-backup-bucket"   # Optional: Change this if using S3
DATE=$(date +'%Y-%m-%d-%H%M%S')
BACKUP_NAME="backup-$DATE.tar.gz"
LOG_FILE="/home/ubuntu/linux-backup-project/backup.log"

# Step 1: Create backup
echo "[$(date)] Starting backup..." >> $LOG_FILE
tar -czf $BACKUP_DIR/$BACKUP_NAME $SRC_DIR 2>> $LOG_FILE

# Step 2: Verify backup creation
if [ $? -eq 0 ]; then
    echo "[$(date)] Backup created successfully: $BACKUP_DIR/$BACKUP_NAME" >> $LOG_FILE
else
    echo "[$(date)] Backup failed!" >> $LOG_FILE
    exit 1
fi

# Step 3: Optional - Upload to S3
if command -v aws &> /dev/null; then
    aws s3 cp $BACKUP_DIR/$BACKUP_NAME $S3_BUCKET >> $LOG_FILE 2>&1
    echo "[$(date)] Backup uploaded to S3 successfully!" >> $LOG_FILE
else
    echo "[$(date)] AWS CLI not installed. Skipping S3 upload." >> $LOG_FILE
fi

# Step 4: Cleanup old backups (older than 7 days)
find $BACKUP_DIR -type f -mtime +7 -name "*.tar.gz" -exec rm {} \;
echo "[$(date)] Old backups deleted." >> $LOG_FILE

echo "[$(date)] Backup process completed." >> $LOG_FILE
echo "--------------------------------------------" >> $LOG_FILE

Save the file, then:
chmod +x backup_script.sh
