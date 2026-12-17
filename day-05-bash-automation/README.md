# Day 5 - Bash Automation

## Automation Bash Practices

### 1. Manual Backup & Restore

Scenario: Suppose you are responsible for maintaining a Linux server and you need to create a backup of the directory contaninig the settings of a service.

Create a backup that:
- It should have a specific and dated name.
- It can be transferred to another system.
- It can be checked for contents.
- It can be restored to a new path.

Answer: [simple_backup.sh](./scripts/simple_backup.sh)

### 2. Linux Automated Backup Manager

Scenario: Design a script that finds two arguments:
```Bash
./backup.sh SOURCE_DIR BACKUP_DIR
```
Excepted capabilities:
| Capability | Decription |
| :--------: | :--------: |
| Argument validation | Ensuring exactly two arguments are provided |
| Source validation | Verifying the existence of the source directory |
| Permission check | Verifying read and access permissions for the directory |
| Destination | Creating the destination directory if necessary 
| Backup | Creating a compressed archive |
| Timestamp | Including the date and time in the backup filename |
| Verification | Checking the integrity of the archive |
| Logging | Recording successes and errors |
| Exit Status | Returning an appropriate exit code |

Two important points: 
- First, the backup directory must not be located inside the source directory; ensure your script checks for this, or at the very least, implement proper validation to prevent such a scenario. 
- Second, after creating the archive, verify its contents using a test operation to ensure that the archive is readable and can be extracted.

Answer: [automated_backup_manager.sh](./scripts/automated_backup_manager.sh)

**I can add this script to cron for daily backup:**
1. Check the cron status
```Bash
systemctl status cron
```
2. Add a cron file
```Bash
sudo vim /etc/cron.d/my-cron
```
3. Add these commands in it
```cron
# Run this command every day at 03:00 AM
# This is a test, it runs automatically by cron
0 3 * * * user_name /usr/bin/env bash /absolute/path/to/devops-learning-lab/day-05-bash-automation/scripts/automated_backup_manager.sh /absolute/source/dir /absolute/backup/dir >> /var/log/my_backup.log 2>&1
```
Now the script runs every day at 03:00am automatically.

#### Backup script and its restore commands
```Bash
# get backup
./scripts/automated_backup_manager.sh SOURCE_DIR BACKUP_DIR
# restore backups
cd /BACKUP_DIR
tar -xzvf "*.tar.gz" -C "/RESTORE_DIR"
```

## Troubleshooting

[Troubleshooting](troubleshooting.md) section includes 4 parts.
Each part is a troubleshooting example about backup, restore or cron.

## Notes

[Notes](notes.md) section includes some definitions and differences.
