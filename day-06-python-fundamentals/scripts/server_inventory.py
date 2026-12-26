#!/usr/bin/env python3
# 
# Task 1 - Server inventory script

servers = { 
    "server-01": {
        "name": "web-01",
        "ip": "192.168.1.10",
        "role": "web",
        "status": "active",
        "disk_usage": 75 },
    "server-02": {
        "name": "web-02",
        "ip": "192.168.1.12",
        "role": "web",
        "status": "active" },
    "server-03": {
        "name": "web-03",
        "ip": "192.168.1.11",
        "role": "web",
        "status": "inactive",
        "disk_usage": 83 }
}

# template of servers with a condition
def template(servers, condition):
    output = ''
    for server in servers.values():
        if condition(server):
            output += (
                f"Server name: {server['name']}\n"
                f"Ip address: {server['ip']}\n"
                f"Role: {server['role']}\n"
                f"Status: {server['status']}\n"
                f"Disk Usage: {server.get('disk_usage', 'Unknown')}\n\n"
                )
    return output

# return information of all servers
def servers_info(servers):
    prompt = "======== Servers Information ========\n"
    prompt += template(servers, lambda server: True)
    return prompt

# return active servers information
def active_servers(servers):
    prompt = "======== Active Servers ========\n"
    prompt += template(servers, lambda server: server['status'] == 'active')
    return prompt

# return servers with high disk usage
def disk_usage(servers):
    prompt = "======== High Disk Usage ========\n"
    prompt += template(servers, lambda server: isinstance(server.get("disk_usage"), (int, float)) and server["disk_usage"] > 80)
    return prompt

# return every usage role in and its number in servers 
def role_based(servers):
    prompt = "======== Number of servers according to role ========\n"
    role_counts = {}
    for server in servers.values():
        role = server["role"]
        role_counts[role] = role_counts.get(role, 0) + 1
    for key, val in role_counts.items():
        prompt += f"{key}: {val}\n"
    return f"{prompt}\n"
    
# return number of active servers
def number_of_active(servers):
    prompt = "======== Number of active servers ========\n"
    count = sum(
        1 for server in servers.values()
        if server["status"] == "active"
    )
    prompt += str(count)
    return f"{prompt}\n"

# main function returns the final values
def main(servers):
    output = ''
    output += servers_info(servers)
    output += active_servers(servers)
    output += disk_usage(servers)
    output += role_based(servers)
    output += number_of_active(servers)
    return output

# print the final output
print(main(servers))
