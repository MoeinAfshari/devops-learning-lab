#!/usr/bin/env python3
#
# Linux System Health Reporter

import subprocess
import sys
import json
from pathlib import Path
from datetime import datetime, timezone


# Default command timeout
COMMAND_TIMEOUT = 5

# Commands and their arguments
COMMANDS = {
    "hostname": ["hostname"],
    "uptime": ["uptime", "-p"],
    "root_disk_usage": ["df", "-h", "/"],
    "memory_usage": ["free", "-h"]
}


# Usage function
def usage():
    script = Path(sys.argv[0]).name

    return (
        f"Usage: python3 {script} [OUTPUT_PATH]\n"
        "OUTPUT_PATH: JSON report destination.\n"
        "Default: /tmp/system-report.json\n"
        f"Example: python3 {script} /tmp/system-report.json\n"
    )


# Safely convert subprocess output to string
def safe_text(value):
    if value is None:
        return ""

    if isinstance(value, bytes):
        return value.decode("utf-8", errors="replace")

    return value


# Execute Linux commands and collect results
def execution(commands):
    results = {}

    for name, cmd in commands.items():

        results[name] = {
            "command": cmd,
            "status": "unknown",
            "exit_code": None,
            "stdout": "",
            "stderr": ""
        }

        result = results[name]

        try:
            completed = subprocess.run(
                cmd,
                capture_output=True,
                text=True,
                check=True,
                timeout=COMMAND_TIMEOUT
            )

            result["status"] = "success"
            result["exit_code"] = completed.returncode
            result["stdout"] = completed.stdout
            result["stderr"] = completed.stderr

        except FileNotFoundError as e:
            result["status"] = "command_not_found"
            result["stderr"] = str(e)

        except PermissionError as e:
            result["status"] = "permission_error"
            result["stderr"] = str(e)

        except subprocess.CalledProcessError as e:
            result["status"] = "failed"
            result["exit_code"] = e.returncode
            result["stdout"] = safe_text(e.stdout)
            result["stderr"] = safe_text(e.stderr)

        except subprocess.TimeoutExpired as e:
            result["status"] = "timeout"
            result["stdout"] = safe_text(e.stdout)
            result["stderr"] = safe_text(e.stderr)

        except OSError as e:
            result["status"] = "os_error"
            result["stderr"] = str(e)

        except Exception as e:
            result["status"] = "unexpected_error"
            result["stderr"] = str(e)

    return results


# Create the final health report
def reporter(checks):

    hostname_result = checks.get("hostname", {})

    hostname = (
        hostname_result.get("stdout", "").strip()
        if hostname_result.get("status") == "success"
        else None
    )

    # Identify unsuccessful checks
    failures = [
        check for check in checks.values()
        if check["status"] != "success"
    ]

    # Calculate failure statistics
    failure_counts = {}

    for failure in failures:
        status = failure["status"]
        failure_counts[status] = failure_counts.get(status, 0) + 1

    # Determine overall status
    if not failures:
        overall_status = "success"
    elif len(failures) == len(checks):
        overall_status = "failure"
    else:
        overall_status = "partial_failure"

    output = {
        "generated_at": datetime.now(timezone.utc).isoformat(),
        "hostname": hostname,
        "checks": checks,
        "overall_status": overall_status,
        "failure_counts": failure_counts
    }

    return output


# Write the JSON report
def json_report(report, outfile):

    try:
        with open(outfile, "w", encoding="utf-8") as file:
            json.dump(
                report,
                file,
                indent=4,
                ensure_ascii=False
            )
            file.write("\n")

        return True

    except (OSError, TypeError, ValueError) as e:
        print(
            f"Error writing JSON report: {e}",
            file=sys.stderr
        )
        return False


# Main function
def main():

    # Validate command-line arguments
    if len(sys.argv) > 2:
        print(usage(), file=sys.stderr)
        return 2

    # Set output path
    if len(sys.argv) == 1:
        outfile = Path("/tmp/system-report.json")
    else:
        outfile = Path(sys.argv[1]).expanduser()

    # Execute system checks
    report_commands = execution(COMMANDS)

    # Generate final report
    final_report = reporter(report_commands)

    # Write JSON file
    if not json_report(final_report, outfile):
        return 3

    print(f"System health report created: {outfile}")
    print(f"Overall status: {final_report['overall_status']}")

    # Return appropriate process exit code
    if final_report["overall_status"] != "success":
        return 1

    return 0


if __name__ == "__main__":
    sys.exit(main())

