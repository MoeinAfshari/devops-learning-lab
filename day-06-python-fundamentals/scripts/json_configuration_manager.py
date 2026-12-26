#!/usr/bin/env python3
#
# Task 2 - JSON Configuration Manager
import json

# return json file as a python variable
def read_json(fname):
    try:
        with open(fname, encoding='utf-8') as f:
            servers = json.load(f)
        return servers

    except FileNotFoundError:
        print(f"Error: {fname} doesn't exist!")
        return None

    except PermissionError:
        print(f"Error: {fname} cannot be accessed.")
        return None

    except json.JSONDecodeError:
        print(f"Error: {fname} contains invalid json.")
        return None


# return a report of servers
def report(servers):
    report_dic = {}

    # total of servers
    report_dic["total_servers"] = len(servers)

    # inactive servers
    report_dic["inactive_servers"] = sum(
        1 for server in servers.values()
        if server["status"] == "inactive"
        )

    # active servers
    report_dic["acitve_servers"] = sum(
        1 for server in servers.values()
        if server["status"] == "active"
        )

    # high disk usage
    report_dic["high_disk_usage"] = 0
    for server in servers.values():
        if isinstance(server.get("disk_usage"), (int, float)) and server["disk_usage"] > 80:
            report_dic["high_disk_usage"] += 1

    # role counts
    role_counts = {}
    for server in servers.values():
        role = server.get("role", "unknown")
        role_counts[role] = role_counts.get(role, 0) + 1
    report_dic["servers_by_role"] = role_counts
    
    return report_dic


# create a json file from report
def write_json(servers, outfile):
    try:
        with open (outfile, 'w') as f:
            json.dump(servers, f)
        return f"The inventory report created as {outfile}.\n"
    except FileNotFoundError:
        print(f"Error: {outfile} path doesn't exist!")
        return None
    except PermissionError:
        print(f"Error: {outfile} cannot be accessed!")
        return None
    except Exception as e:
        print(f"Error: {e} error occurred!")
        return None


# the main function returns a message if report inventory json file is created
def main(fname, outfile):
    servers = read_json(fname)
    servers = report(servers)
    servers = write_json(servers, outfile)
    return servers

# run the main function
print(main("../examples/servers.json", "../outputs/inventory_report.json"))
