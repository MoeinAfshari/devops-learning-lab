## Notes

1. The difference between `mv`, `cp`, `rm`: `mv` is used to move or rename some files or directories. `cp` is used to copy some files or directories and `rm` is used to remove some files or directories.

2. Usage of `find` and its important options: `find` is used to find some files or directories according to a pattern, list them, execute a command on them, ... . 
Find important options:
| Option | What It Does | Example |
| :----: | :----------: | :-----: |
| -name "pattern" | Searches files by name (case-sensitive). | `find ~ -name "notes.txt"` |
| -iname "pattern" | Case-insensitive name search. | `find ~ -iname "notes.*"` |
| -type f/d | Finds only files (f) or directories (d). | `find /var/log -type f` |
| -size +10M | Finds files larger than 10MB. | `find / -size +100M` |
| -mtime -7 | Finds files modified in the last 7 days. | `find ~ -mtime -7` |
| -perm 644 | Finds files with specific permissions. | `find ~ -perm 644` | 
| -exec | Runs commands on found files (e.g., delete). | `find . -name "*.tmp" -exec rm {} \;` |
| -empty | Finds empty files/directories. | `find ~ -empty` |

3. The difference between archive and compression: Archiving means that you take some files and directories and combine them into one file, with no difference in size. While compression is a process of taking some input data, and by using some sophisticated algorithms, compressing it (transform the bits, effectively), in order to have the same entity that weighs less size.

4. Important commands of `tar` and `gzip`:
```Bash
# Create a gizp compress archive
tar -czvf file.tar.gz file1 file2 dir1
# Extract an compress archive in another path
tar -xzvf file.tar.gz -C /another/path
# See input of archive without extract
tar -tvf file2.tar
```
```Bash
# zip some files
echo 1 > 1.txt ; echo 2 > 2.txt; echo 3 > 3.txt;
gzip 1.txt; gzip 2.txt; gzip 3.txt;
cat 1.txt.gz 2.txt.gz 3.txt.gz > all.gz
# unzip
gunzip all.gz
```

5. The concept of backup and restore: Data backup is the process of storing additional copies of your data in physical or virtual locations distinct from your data files in storage. Data recovery, often known as a restore, is required when data of any sort is no longer readable or has been corrupted by a malicious alteration. The act, process, or occurrence of recovering data following inadvertent loss or corruption is known as recovery. The cost of recovering data is high.

6. Backup verification: After backup creation we should check the backup exists or not, it's healty and it's restorable. Backup verification is really important because all cost of backups depends to they are restorable or not.

7. Backup retention: Backups usually have retention; it means they usually should remove or pass to aother directory after a time like 7 days. We should define retention to our backups. if we don't have retention, the disk might fill up and some of my important data could be lost.

8. Crontab structure: 
```text
MIN HOUR DOM MON DOW CMD
```
For example:
```cron
0 9 * * 1-5 /home/sujal/myscript.sh
```
It means every work day (Mon-Fri) at 09:00 AM, run this command.

9. The difference between User Crontab and System Crontab: User crontab is the interface provided by the system for users to manipulate their crontabs: `crontab -e`. System crontab is used to implement a system-wide crontab: `sudo vim /etc/crontab`.

10. Cron Environment and Why Use Absolute Paths: One of the most common reasons cron jobs fail is the environment. When you run a command in your terminal, your shell has all your environment variables loaded, `PATH`, `HOME`, aliases, and more. Cron runs with a minimal environment, so commands that work perfectly in your terminal may silently fail in cron. always use absolute paths in cron jobs.
Setting environment variables in Crontab:
```cron
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
HOME=/home/pete

30 2 * * * /home/pete/scripts/backup.sh
```
