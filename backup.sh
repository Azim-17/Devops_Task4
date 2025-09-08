#!/bin/bash

MAIN_DIR="/Users/apple/mail_backup"
BACKUP_DIR="/Users/apple/backup/backup_$(date +"%Y-%m-%d_%H-%M-%S")"

START_DATE="2024-09-01"
END_DATE="2024-09-02"

mkdir -p "$BACKUP_DIR"

find "$MAIN_DIR" -type f -newermt "$START_DATE" ! -newermt "$END_DATE" -exec cp --parents {} "$BACKUP_DIR" \;

echo "Backup saved in $BACKUP_DIR"

