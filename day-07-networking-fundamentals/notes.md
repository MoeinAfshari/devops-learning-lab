## Day 07 Notes

### 1. Networking Fundamentals

Computer network is a collection of interconnected devices that communicate with each other to exchange data and resources. It enables efficient communication and supports services like email, file sharing, and internet access.
- Nodes are physical devices such as computers, mobiles, or printers.
- Routers and switches control the flow of information.
- Transmission media carry data from one device to another.
- Wired media includes Ethernet and optical fiber cables.

### 2. OSI Model

The OSI (Open Systems Interconnection) Model is a conceptual framework created by the International Organization for Standardization (ISO) to describe how data is transmitted across a network using a structured seven-layer architecture.
When data moves from one device to another, it travels down through all 7 layers at the sender's end, then climbs back up through all 7 layers at the receiver's end.
7. Application Layer: Creates the data.
6. Presentation Layer: Formats and encrypts the data.
5. Session Layer: Establishes and manages the connection.
4. Transport Layer: Breaks data into segments for reliable delivery.
3. Network Layer: Packages segments into packets and routes them.
2. Data Link Layer: Frames the packets and sends them to the next device.
1. Physical Layer: Converts frames into bits and transmits them.

### 3. TCP/IP Model

The TCP/IP model is a layered networking framework that explains how data is communicated between devices over a network using standardized protocols to ensure reliable and efficient transmission.
When Sending Data (From Sender to Receiver)
4. Application layer allows software such as web browsers and email clients to create and send data.
3. Transport layer divides data into segments and uses TCP or UDP to manage communication and delivery.
2. Internet layer adds IP addresses to packets and routes them across networks to the destination.
1. Network access layer converts packets into frames and transmits them through Ethernet, Wi-Fi, or other physical networks.

### 4. Network Devices

1. Layer 1 Devices: Physical Layer
- Hub
- Repeater
- Modem

2. Layer 2 Devices: Data Link Layer
- Switch
- Bridge
- Access Point (AP)

3. Layer 3 Devices: Network Layer
- Router
- Brouter (Bridging Router)

4. Layer 4-7 Devices: Advanced Processing
- Gateway
- Firewall

### 5. MAC Address and IP Address

| MAC Address | IP Address |
| :---------: | :--------: |
| MAC Address stands for Media Access Control Address. | IP Address stands for Internet Protocol Address. |
| MAC Address is a six byte hexadecimal address. | IP Address is either a four-byte (IPv4) or a sixteen-byte (IPv6) address. |
| A device attached with MAC Address can retrieve by ARP protocol. | A device attached with IP Address can retrieve by RARP protocol. |
| NIC Card's Manufacturer provides the MAC Address. | Internet Service Provider provides IP Address. |
| MAC Address is used to ensure the physical address of a computer. | IP Address is the logical address of the computer. |
| MAC Address operates in the data link layer. | IP Address operates in the network layer. |
| MAC Address helps in simply identifying the device. | IP Address identifies the connection of the device on the network. |
| MAC Address of computer cannot be changed with time and environment. | IP Address modifies with the time and environment. |
| MAC Addresses can't be found easily by a third party. | IP Addresses can be found by a third party. |
| It is a 48-bit address that contains 6 groups of 2 hexadecimal digits, separated by either hyphens (-) or colons(:). Example: 00:FF:FF:AB:BB:AA or 00-FF-FF-AB-BB-AA | IPv4 uses 32-bit addresses in dotted notations, whereas IPv6 uses 128-bit addresses in hexadecimal notations. Example: IPv4: 192.168.1.1 IPv6:  FFFF:F200:3204:0B00 |
| No classes are used for MAC addressing. | IPv4 uses A, B, C, D, and E classes for IP addressing. |
| MAC Address sharing is not allowed. | In IP address multiple client devices can share the IP address. |
| MAC address help to solve IP address issue. | IP addresses never able to solve MAC address issues. |
| MAC addresses can be used for broadcasting. | The IP address can be used for broadcasting or multicasting. |
| MAC address is hardware oriented. | IP address is software oriented. |
| While communication, Switch needs MAC address to forward data. | While communication, Router need IP address to forward data. |

### 6. IPv4 and IPv6

| IPv4 | IPv6 |
| :--: | :--: |
| Uses a 32-bit IP address. | Uses a 128-bit IP address. |
| Uses decimal dot-separated notation (e.g., 192.168.0.1). | Uses hexadecimal colon-separated notation (e.g., 2001:db8::1). |
| Provides a limited address space of about 4.3 billion addresses. | Provides an extremely large address space for future growth. |
| Supports manual configuration and DHCP. | Supports SLAAC, DHCPv6, and manual configuration. |
| End-to-end connectivity is often affected due to NAT. | End-to-end connectivity is restored without NAT. |
| IPsec support is optional. | IPsec support is built into the protocol design. |
| Fragmentation is performed by both sender and routers. | Fragmentation is performed only by the sender. |
| Does not support flow-based packet identification. | Uses a Flow Label field for packet flow identification. |
| Includes a header checksum. | Does not include a header checksum. |
| Supports broadcast communication. | Uses multicast and anycast instead of broadcast. |
| Header size is variable (20–60 bytes). | Header size is fixed at 40 bytes. |
| Uses address classes (A, B, C, D, and E). | Does not use address classes. |
| Supports Variable Length Subnet Masking (VLSM). | Uses prefix-based addressing. |
| Example address: 66.94.29.13. | Example address: 2001:db8::1. |

### 7. Private IP and Public IP

| Private IP Address | Public IP Address |
| Used within a local or private network | Used for communication over the internet |
| Not routable on the public internet | Routable on the public internet |
| Scope is limited to the local network | Scope is global |
| Assigned by router or DHCP server | Assigned by ISP |
| Unique within a local network | Globally unique |
| Requires NAT for internet access | Does not require NAT |
| Hidden from external networks | Visible on the internet |
| Uses reserved private IP ranges | Uses globally assigned IP ranges |
| Freely usable inside networks | May involve additional ISP cost |
| Example: 192.168.1.10 | Example: 203.0.113.10 |

### 8. Subnet and Subnet Mask

Subnetting is the process of dividing a large IP network into smaller logical networks called subnets. Each subnet allows devices to communicate efficiently, improving network performance, security, and manageability.
A subnet mask is a 32-bit number used in IP addressing to separate the network portion of an IP address from the host portion. For example: `255.255.255.0`.


### 9. CIDR

Instead of using a long subnet mask (e.g., 255.255.255.0), CIDR uses a simple format like /24. The number after the slash (/n) represents the number of bits used for the network portion of the IP address.
For example:
```Plain text
The range of a subnet is: 193.1.2.0 to 193.1.2.127
The subnet mask: 255.255.255.128
The CIDR format of subnet: 193.1.2.0/25
```

### 10. Default Gateway

The default gateway is the node that forwards the packet from the source to other networks when there is no routing information about the destination i.e. host (or router) does not know where the destination is present.

### 11. Routing

Network routing is the process of selecting the best path for data to travel across one or more networks. Routing determines the path IP packets follow from source to destination.
**Working of routing:**
1. Communication Start - A device (client or server) starts communication using the HTTP protocol.
2. Data Packets: The data is broken into small packets. Each packet is tagged with the destination IP address.
3. Routing Table - Routers use a routing table to find the best and shortest path to the destination.
4. Hopping - Packets travel through multiple routers (hops) to reach the destination. There is a limit on the number of hops; if exceeded, the packet is dropped and retransmitted.
5. Destination - Packets reach the destination, are reassembled, and checked for errors.

### 12. NAT

Network Address Translation (NAT) allows multiple devices in a private network to access the internet using a single public IP address.
The working of NAT is explained below:
1. A device sends a request, reaches the NAT enabled router.
2. Router replaces the private IP with its public IP and assigns a unique port.
3. NAT stores this mapping in the NAT table.
4. When the server responds, NAT uses the stored entry to send the packet to the correct internal device.

### 13. DNS and DHCP

| DNS | DHCP |
| :-: | :--: |
| DNS stands for Domain Name System. | DHCP stands for Dynamic Host Configuration Protocol. |
| It works in 53 port number. | It works in 67 and 68 port number. |
| The protocol supported by DNS are: UDP and TCP. | In this only UDP protocol is used. |
| DNS is decentralized system. | DHCP is centralized system. |
| In DNS, with the help of DNS server, domain names are translated into IP addresses and IP addresses are translated into domain names.	| While in DHCP, DHCP server is used to configures the hosts mechanically. |
| DNS management involves configuring and maintaining DNS servers and records. | DHCP management involves configuring and maintaining DHCP servers, setting lease times, and managing IP address pools. |
| With the help of DNS, we don't need to remember the IP address. | It is reliable IP configuration. |

### 14. TCP vs UDP

| TCP | UDP |
| Connection-oriented and uses a three-way handshake. | Connectionless and no handshake. |
| Guarantees reliable data delivery. | Does not guarantee delivery. |
| Uses acknowledgements (ACKs). | No acknowledgements. |
| Supports retransmission of lost packets. | No retransmission support. |
| Ensures packets are delivered in order. | Does not ensure ordering. |
| Provides flow control and congestion control. | No flow or congestion control. |
| Slower due to higher overhead. | Faster with minimal overhead. |
| Variable header size (20–60 bytes). | Fixed header size (8 bytes). |
| Treats data as a continuous byte stream. | Treats data as independent messages. |
| Does not support broadcasting or multicasting. | Supports broadcasting and multicasting. |
| Used by HTTP, HTTPS, FTP, SMTP. | Used by DNS, DHCP, VoIP, streaming. |

### 15. Port Numbers

A port number is a 16-bit number used to identify network services on a device. Since it is 16 bits, it can have values from 0 to 65535, giving enough unique numbers to support many applications running simultaneously.

#### Types of Ports

1. Physical Ports like USB, Ethernet(RJ45), HDMI, ... .
2. Logical/Network Ports, each port is divided into different groups.
- Well-known Ports (0-1023) like: HTTP(80), ...
- Registered Ports (1024-49151) like: databases (MySQL 3306), ...
- Dynamic/Private Ports (49152-65535)
3. Serial and Parallel Ports like COM, LPT, ...
4. Virtual Ports like virtual machines

**Common port numbers**
| Port Number | Application / Service |
| :---------: | :-------------------: |
| 20, 21 | FTP (File Transfer Protocol) |
| 22 | SSH (Secure Shell) |
| 23 | Telnet (Terminal Network) |
| 25 | SMTP (Simple Mail Transfer Protocol) |
| 53 | DNS (Domain Name System) |
| 67 / 68 | DHCP (Dynamic Host Configuration Protocol) |
| 80 | HTTP (Hypertext Transfer Protocol) |
| 110 | POP3 (Post Office Protocol version 3) |
| 143 | IMAP (Internet Message Access Protocol) |
| 443 | HTTPS (Hypertext Transfer Protocol Secure) |
| 3306 | MySQL (My Structured Query Language) |
| 3389 | RDP (Remote Desktop Protocol) |

### 16. Switch vs Router

| Router | Switch |
| :----: | :----: |
| The main objective of router is to connect various networks simultaneously. | While the main objective of switch is to connect various devices simultaneously. |
| It works in network layer. | While it works in data link layer. |
| Router is used by LAN as well as MAN. | While switch is used by only LAN. |
| Through the router, data is sent in the form of packets. | While through switch data is sent in the form of  frame. |
| There is less collision taking place in the router. | While there is no collision taking place in full duplex switch. |
| Router is compatible with NAT. | While it is not compatible with NAT. |
| Router is a relatively much more expensive device than switch. | Switch is an expensive device than hub. but cheaper than router. |
| maximum speed for wireless is 1-10 Mbps and maximum speed for wired connections is 100 Mbps. | Maximum speed is 10Mbps to 100Mbps. |
| Router needs at least two networks to connect. | Switch needs at least single network is to connect. |
| The types of routing are: Adaptive and Non-adaptive routing. | The types of switching are: Circuit, Packet, and Message Switching. |

### 17. OSI Model vs TCP/IP

| OSI Model | TCP/IP Model |
| 7 layers: Physical, Data Link, Network, Transport, Session, Presentation, Application	| 4 layers: Network Access(Link layer), Network/Internet, Transport, Application |
| Separate Session layer manages connections/synchronization | No separate Session layer; handled in Application layer |
| Presentation layer handles data formatting/encryption	| Data formatting/encryption done within Application layer |
| Theoretical model developed by ISO for standardization | Practical model developed by DoD for Internet use |
| Each layer strictly independent with clear interfaces	| Layers more integrated, less strict boundaries |
| No specific protocols defined, just functions | Defines specific protocols: TCP, UDP, IP, HTTP, etc. |
| Used as reference for teaching/network design | Actual protocol stack used by Internet globally |
| Developed before widespread Internet use | Developed specifically for ARPANET/Internet implementation |
