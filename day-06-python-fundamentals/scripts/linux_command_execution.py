#!/usr/bin/env python3
#
# Task 3 - Linux Command Execution
import subprocess

# return a dictionary of commands and their executions
def execution(commands):
    result_dic = {}

    for name, cmd in commands.items():
        result_dic[name] = {}
        dic = result_dic[name]

        try:
            result = subprocess.run(
                cmd,
                capture_output=True,
                text=True,
                check=True,
                timeout=5
            )

            dic["status"] = "success"
            dic["exit_code"] = result.returncode
            dic["output"] = result.stdout
            dic["error"] = result.stderr

        except subprocess.CalledProcessError as e:
            dic["status"] = "failed"
            dic["exit_code"] = e.returncode
            dic["output"] = e.stdout
            dic["error"] = e.stderr

        except subprocess.TimeoutExpired as e:
            dic["status"] = "timeout"
            dic["exit_code"] = "unknown" 
            dic["output"] = e.stdout
            dic["error"] = e.stderr

        except Exception as e:
            dic["status"] = "unknown error"
            dic["exit_code"] = "Unknown"
            dic["output"] = ''
            dic["error"] = e

    return result_dic


# return the dictionary of defined commands execution
def main():
    commands = {
        "hostname": ["hostname"], 
        "uptime": ["uptime"], 
        "root_disk_usage": ["df", "-h", "/"],
        "memory_usage": ["free", "-h"]
        }

    return execution(commands)


# run the main function
print(main())
