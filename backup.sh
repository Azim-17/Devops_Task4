#!/bin/bash

MAIN_DIR="/Users/apple/mail_backup"
BACKUP_DIR="/Users/apple/backup/backup_$(date +"%Y-%m-%d_%H-%M-%S")"


read -p "Enter start date (YYYY-MM-DD): " START_DATE
read -p "Enter end date (YYYY-MM-DD): " END_DATE

mkdir -p "$BACKUP_DIR"

find "$MAIN_DIR" -type f -newermt "$START_DATE" ! -newermt "$END_DATE" -exec cp --parents {} "$BACKUP_DIR" \;

echo "Backup saved in $BACKUP_DIR"

