# Python Fundamentals for DevOps

The goal of the project is to use Python to collect basic information about a Linux Server, generate reports, and store them in JSON format. 
This project is directly related to the daily work of DevOps.

**Program Specifications** 
Th `system_health_report.py` file should perform the following tasks: 
1. Collect system information Run these commands using `subprocess`:
| Command | Target |
| :-----: | :----: |
| `hostname` |  System name |
| `uptime -p` | System up time |
| `df -h /` |  Root disk space status |
| `free -h` | Memory status |
2. The results should be stored in a structure including List and Dictionary. 
For example, each Check could have the following information: 
- Check name. 
- Executed command.
- Execution status.
- Output Error message if any.
3. Generate JSON report 
The program should save the output as a JSON file. 
General format of the report:
```JSON
{
  "generated_at": "timestamp",
  "hostname": "server-name",
  "checks": [
    {
      "name": "disk_usage",
      "status": "success",
      "output": "..."
    },
    {
      "name": "memory",
      "status": "success",
      "output": "..."
    }
  ],
  "overall_status": "success"
}
```
4. Error Handling: 
The application must exhibit predictable behavior in the following scenarios: 
- A Linux command is not installed.
- A command terminates with a non-zero (failure) exit code. 
- The execution of a command exceeds the specified time limit. 
- The output file path is invalid.
- It is impossible to write the JSON file.
5. Program Input The program must be able to receive the JSON output path from the input argument. 
For example:
```Bash
python3 scripts/system_health_report.py /tmp/system-report.json
```
If no input argument is received, you must choose a default path.

**Expected Tests**
| Scenario | Expected Result Normal |
| :------: | :--------------------: |
| Program Execution | Generate JSON |
| Command Not Found | Log Error |
| Failed Command | Record Failed Status |
| Invalid Output Path | Display Appropriate Error |
| Multiple Command Output | Record Each Check Independently |

**Answer:** [Linux system health reporter](/scripts/system_health_reporter.py)

## Learning Tasks

### Task 1 - Server Inventory

Suppose you are responsible for managing several Linux servers and you want to store their data in Python. Create a List of Dictionaries.
Now, perform the following operations: 
1. Display information for all servers. 
2. Show only the 'Active' servers. 
3. Identify servers where disk usage exceeds 80%. 
4. Calculate the number of servers grouped by their role. 
5. Write a function that returns the count of 'Active' servers. 
6. Ensure the program does not crash unexpectedly if the `disk_usage` value is missing for a server.

Answer: [server inventory](./scripts/server-inventory.py)

### Task 2 - JSON Configuration Manager

Create a file named `servers.json`. 
This file should contain information about several test servers in JSON format.
Your Python program must: 
1. read the JSON file.
2. Convert the data into Python data structures.
3. Calculate the total number of servers.
4. Identify inactive servers.
5. Generate a summary report in the form of a dictionary.
6. And save the output to a new file named `inventory_report.json`. 
For example, the report output could include the following fields:
```JSON
{
  "total_servers": 3,
  "active_servers": 2,
  "inactive_servers": 1,
  "high_disk_usage": 1
}
```

Answer: [JSON configuration manager](/scripts/json_configuration_manager.py)

### Task 3 - Linux Command Execution

Now we want to connect Python to Linux. 
Run the following commands using subprocess.run():
```Bash
hostname
uptime
df -h /
free -h
```
For each command: 
- Get the standard output. 
- Check the exit code. 
- Get the error if the command fails. 
- Store the output in a dictionary.

Answer: [Linux command execution](/scripts/linux_command_execution.py)

## Troubleshooting Tasks - Debugging python scripts

[Troubleshooting](troubleshooting.md) includes four scenarios that I tried to answer them.

## Notes

[Notes](notes.md) section includes some notes about today's lessons.
