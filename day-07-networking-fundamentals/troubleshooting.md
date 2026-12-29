## Troubleshooting Tasks

### Scenario 1 - Different Subnets

We have two servers:
```Plain text
Server A:
IP: 192.168.10.20
Subnet Mask: 255.255.255.0

Server B:
IP: 192.168.20.30
Subnet Mask: 255.255.255.0
```
Both servers are connected to a switch. 
The problem is that they cannot communicate with each other. 
Questions: 
- Are these two servers on the same subnet? 
- Can the switch alone connect these two networks? 
- What device or configuration do we need to connect them?

#### Answer

```Plain text
Server A: 192.168.10.20/24
Network:  192.168.10.0/24

Server B: 192.168.20.30/24
Network:  192.168.20.0/24
```
- They are in different subnets.
- Connecting two servers to the same Layer 2 Switch doesn't automatically allow communication between different IP subnets.
- To enable communication, you need a Layer 3 routing mechanism, such as:
  - A Router.
  - A Layer 3 Switch.
  - Another device performing IP routing.
**Note:**
- Same subnet + Layer 2 connectivity: direct communication is possible without a gateway.
- Different subnets: routing is normally required.

### Scenario 2 - DNS Problem

A server can connect to a destination server by IP, but not by Domain Name.
For example:
```Plain text
http://192.0.2.10
```
works but:
```Plain text
http://example.com
```
doesn't work.
Where do you think the most likely problem is? 
Explain what part of the connection needs to be checked.

#### Answer

When a server can access a destination through its IP address but not its domain name, DNS resolution is a strong suspect.
Troubleshooting workflow:
```Plain text
Application
    |
    v
DNS Resolver configured?
    |
    v
Can the DNS Resolver be reached?
    |
    v
Can the Resolver resolve the domain?
    |
    v
Is the returned IP correct?
```

### Scenario 3 - Port Connectivity

A Python program is running on a server and PostgreSQL is installed on the same server. 
The server is reachable on the network, but the program cannot connect to the database. 
Information:
```Plain text
Server IP: 192.168.1.20
Database Port: 5432
```
What are the possible causes of this problem? 
Explain the difference between IP Connectivity and Application Port Availability.

#### Answer

The possible causes of this problem:
1. PostgreSQL isn't running.
2. PostgreSQL isn't listening on the expected IP address.
3. PostgreSQL is listening on a different port.
4. Firewall blocks TCP port 5432.
5. `pg_hba.conf` rejects the client.
6. Authentication credentials are incorrect
7. Closed database port.
8. VLAN configuration.
9. Network connectivity problems.

| Check | What it tells you |
| :---: | :---------------: |
| IP Connectivity | Whether an IP-level path to the destination exists |
| Port Availability | Whether a specific TCP/UDP port can be reached |
| Application Availability | Whether the application is actually functioning |

### Scenario 4 - DHCP Problem

A computer was supposed to receive an IP address from the DHCP Server, but the following address was assigned to it:
```Plain text
169.254.12.20
```
Questions: 
1.  What does this IP range mean? 
2. Why might a device be assigned such an address? 
3. Does this necessarily mean that the Internet is available? 
4. What parts of the DHCP process might be problematic?

#### Answer

1. `169.254.0.0/16` is the IPv4 link-local address range. 
2. It's used when a device can't obtain a normal IPv4 address through DHCP and automatically assigns itself a Link-Local address. This mechanism is commonly called APIPA (Automatic Private IP Addressing).
```Plain text
DHCP Server
     |
     X  DHCP request fails
     |
Computer
     |
     v
Automatically assigns:
169.254.12.20/16
```
DHCP did not assign this IP address. The client automatically configured it because it couldn't obtain a DHCP lease.
3. Normally, No.
4. There are several possible causes:
| Possible problem | Explanation |
| DHCP Server unavailable | Server isn't running or reachable |
| DHCP Scope exhausted | No available IP addresses in the DHCP pool |
| VLAN misconfiguration | Client is connected to the wrong VLAN |
| DHCP Relay problem | Requests aren't forwarded between networks |
| Firewall restrictions | DHCP packets are blocked |
| Network connectivity | Physical or Layer 2 connectivity problem |

**Note: How does DHCP normally work?**
DHCP DORA Process:
1. Discover: Client broadcasts a request to find DHCP servers.
2. Offer: DHCP servers offers an IP address and configuration.
3. Request: Client requests the offered address.
4. Acknowledge: DHCP server confirms the lease.
