# Day 07 - Networking Fundamentals

## Portfolio Task - DevOps Network Design

The goal is to be able to design and document the network architecture of a small DevOps infrastructure.
[DevOps network design](network-design.md)

## Troubleshooting Tasks

I have 4 troubleshooting scenarios and answered them.
They're in the [troubleshooting](troubleshooting.md) file.

## Learning Tasks

### Task 1 - How does a network request work?

Suppose the user enters the following address in their browser:
```Plain text
https://example.com
```
Please explain the communication process, from the very beginning up to receiving a response. 
Answer the following questions: 
1. How does the browser find the IP address associated with `example.com`? 
2. What role does DNS play in this process? 
3. If the destination is not on the same subnet, where does the computer send the packet? 
4. What is the role of the Default Gateway? 
5. What is the function of a MAC address when sending a frame? 
6. When does the TCP three-way handshake occur? 
7. How does HTTPS differ from HTTP? 
8. What is the purpose of Port 443?

#### Answer
1. DNS resolution order
```
Browser DNS Cache
        ↓
OS DNS Cache / Hosts File
        ↓
Recursive DNS Resolver
ISP DNS or Public DNS
        ↓
Root DNS Server
        ↓
TLD DNS Server
.com, .org, .net, etc.
        ↓
Authoritative DNS Server
        ↓
IP Address returned
```
2. DNS purpose
DNS translates domain names into IP addresses through DNS records.
3. Destination outside the subnet
Your computer checks whether the destination IP belongs to its local subnet. If not, it sends the packet towards a router.
4. Default gateway
A computer checks its routing table to find the appropriate route for the destination IP.
- If a specific route exists, it uses that route.
- If no more specific route matches, it can use the Default Route.
- The Default Route normally points to the Default Gateway.
5. MAC Address
MAC Address is used on the eathernet. MAC addresses are used for communication over the local Layer 2 link, not for end-to-end communication across the Internet.
6. TCP Three-way handshake
```Plain text
Client              Server
  |                   |
  |------ SYN ------->|
  |                   |
  |<---- SYN-ACK -----|
  |                   |
  |------ ACK ------->|
  |                   |
  Connection established
```
TCP provides:
- Reliable data delivery.
- Ordered byte-stream delivery.
- Retransmission of lost data.
- Flow and congestion control.
7. HTTPS
HTTPS is HTTP secured using TLS.
8. Port 443
Port 443 is the default HTTPS port.

### Task 2 - IP Addressing & Subnetting

Calculate the required items for each of the following networks:
| Network | CIDR |
| :-----: | :--: |
| A | 192.168.10.0/26 |
| B | 10.20.30.64/27 |
| C | 172.16.8.128/25 |
For each network, specify: 
1. Subnet Mask. 
2. Network Address.
3. Broadcast Address.
4. First Usable IP.
5. Last Usable IP.
6. Number of Usable Hosts.
Then answer this question: 
Why can't two servers with different IPs necessarily communicate directly with each other?

#### Answer

**Network A – 192.168.10.0/26**
| Property | Your answer |
| :------: | :---------: |
| Subnet Mask | 255.255.255.192 |
| Network Address | 192.168.10.0 |
| Broadcast | 192.168.10.63 |
| First Host | 192.168.10.1 |
| Last Host | 192.168.10.62	|
| Usable Hosts | 62 |

**Network B – 10.20.30.64/27**
| Property | Your answer |
| :------: | :---------: |
| Subnet Mask | 255.255.255.224	|
| Network Address | 10.20.30.64	|
| Broadcast | 10.20.30.95 |
| First Host | 10.20.30.65	|
| Last Host | 10.20.30.94 |
| Usable Hosts | 30 |

**Network C – 172.16.8.128/25**
| Property | Your answer |
| :------: | :---------: |
| Subnet Mask | 255.255.255.128	|
| Network Address | 172.16.8.128 |
| Broadcast | 172.16.8.255 |
| First Host | 172.16.8.129 |
| Last Host | 172.16.8.254 |
| Usable Hosts | 126 |

If they are in different IP subnets, they normally need a router to communicate.
One clarification: having the same subnet is not an absolute guarantee of connectivity. They also need appropriate Layer 2 connectivity and no blocking firewall or VLAN restrictions.

### Task 3 - TCP, UDP and Ports

For the following scenarios, determine whether TCP or UDP is used and why.
| Service | Standard Port |
| :-----: | :-----------: |
| SSH | 22 |
| DNS | 53 |
| HTTP | 80 |
| HTTPS | 443 |
| DHCP Server/Client | 67/68 |
| PostgreSQL | 5432 |
For each: 
- Identify the transport protocol. 
- Explain its use. 
- Tell us why we need a port number.

#### Answer

| Service | Protocol |
| :-----: | :------: |
| SSH | TCP	|
| DNS | UDP and TCP |
| HTTP | TCP |
| HTTPS | TCP |
| DHCP | UDP |
| PostgreSQL | TCP |

SSH (Secure Shell) connects you to another system, remotely.
DNS finds the ip address of a domain name. It uses UDP 53 for many ordinary queries.
HTTP is an Application Layer protocol used to transfer resources such as HTML documents, images, JSON and other content.
HTTPS is secure HTTP. Security comes from TLS encryption, authentication and integrity protection.
DHCP creates dynamic host ip addresses. 
PostgreSQL is database.

### Task 4 - Switch, Router, MAC and IP

Answer the following questions: 
1. What is the difference between a MAC address and an IP address? 
2. Does a MAC address remain unchanged throughout the entire path across the Internet? 
3. How does a switch decide which port to send a frame to? 
4. How does a router determine the path for forwarding a packet? 
5. What role does ARP play in communication within a local network? 
6. If two devices are on the same subnet, do they need a default gateway to communicate with each other?

#### Answer

1. MAC vs IP Address
| MAC Address | IP Address |
| :---------: | :--------: |
| Layer 2 identifier | Layer 3 address |
| Usually associated with a network interface | Assigned to a network interface |
| Typically 48 bits for Ethernet | IPv4 uses 32 bits |
| Usually factory-assigned, but can be changed or randomized | Can be static or dynamic |
| Used for local network frame delivery | Used for routing between networks |
2. MAC Address just is used in the ethernet network. They are used within local Layer 2 networks.
3. When a frame arrives, the switch checks its destination MAC address and forwards it through the appropriate port.
4. A Router compares the destination IP against its Routing Table and selects the most specific matching route.
5. ARP finds the MAC Address associated with an IPv4 Address on the local network.
6. Two servers in the same subnet normally do not need a Default Gateway to communicate directly with each other.

## Notes

I have some documentation notes about [networking fundamentals](notes.md).
