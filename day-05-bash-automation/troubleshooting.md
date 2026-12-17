## Troubleshooting Tasks

### 1. Recursive Backup

Scenario: Suppose you have a backup script that saves its archive output within the same source directory. 
After running it a few times, the size of the backups becomes unusually large. Identify the cause and propose an appropriate solution.

Answer:

The problem occurs because the backup destination is inside the source directory. Every new backup can include previously generated backup archives, causing the archive size to grow rapidly.

### 2. Cron Job Doesn't Work

You run a script manually and it works correctly, but when you schedule it via Cron, no backup is created. 
Check the following: 
- relative and absolute paths.
- the PATH variable.
- file execution permissions.
- the user associated with the Cron job.
- environment variables.
- and error output.

Answer:

1. Read the script.
2. Check paths, they should be absolute paths.
3. Inspect permissions using: `stat /path/to/script.sh`.
4. Verify which user owns the Cron Job.
5. Check user jobs: `crontab -l`
6. Check system logs.
```Bash
grep CRON /var/log/syslog
journalctl -u cron
```

### 3. Incorrect Restore Location

You have a Backup that contains the `app-config` directory and the files inside it. 
But after Extract, the files are in the wrong path. 
Check how you can control the Extract location and view the contents of the Archive before Restore.

Answer:

Listing archive contents:
```Bash
tar -tzvf backupfile
```
Extracting into a specific directory:
```Bash
mkdir -p directory_to_restore
tar -xzvf backupfile -C directory_to_restore
```

### 4. Cron Output

A Cron Job runs, but you don't know if it was successful or if it failed. 
How do you save standard output and errors to a log file?

Answer:

Change cron job to:
```cron
M H DOM M DOW command >> /var/log/my_script.log 2>&1
```
